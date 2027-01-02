<#
.SYNOPSIS
  Program a new ANZVP1202SOM's regulators (LTM4673 @ 0x5C, LTM4681 @ 0x41 /
  0x4F) from the golden configuration image in golden/, then verify.

.DESCRIPTION
  Input  : golden/ANZVP1202SOM_<part>_<addr>.json  (captured from a known-good
           SOM with capture_golden.ps1; register list from golden/register_map.json)
  Output : programmed regulators + backup/log in results/pmbus/

  Per device (in the order of golden/*.json):
    1. select SOM mux channel, probe, check PMBUS_REVISION / MFR_MODEL
    2. survey: read every programmable register (all pages: LTM4673 0-3,
       LTM4681 0x41 p0/p1 = ch0/ch1, 0x4F p0/p1 = ch2/ch3) and compare
       with golden
    3. if anything differs (or -Force):
         a. back up the current configuration (golden-schema JSON)
         b. SAFE SEQUENCE (default): switch outputs OFF (OPERATION=0x00) for
            rails the golden image says must be ON, program every register,
            then switch those rails ON again with the golden OPERATION value.
            -KeepOutputs skips the off/on wrap (only registers that differ
            are written; rails are not disturbed).
         c. STORE_USER_ALL (0x15) + poll MFR_COMMON until not busy (unless -NoStore)
    4. verify: read every programmable register back == golden, check READ_VOUT
       against the golden VOUT_COMMAND (+/-2.5 %) and STATUS for rails that
       must be ON.  Capture-only registers (WRITE_PROTECT, MFR_ADDRESS, ...)
       are reported but never written; registers flagged "writable": false in
       golden/register_map.json (LTM4681 0xF7 MFR_ICHIP_CAL_GAIN) are verified
       by readback but never written.

  -VerifyOnly  read-only check against the golden image (no writes, no backup)
  -DryRun      same read-only survey, prints what would be written
  -NoStore     program volatile registers only (lost on power cycle)
  -KeepOutputs do not switch outputs off/on while programming
  -Force       rewrite every programmable register even if it already matches
  -VerifyNvm   after STORE, RESTORE_USER_ALL and verify again (proves NVM);
               the LTM4681 channels switch off and soft-start during this.
               SKIPPED on LTM4681: RESTORE_USER_ALL makes the part re-read the
               resistor-config pins (MFR_CONFIG_ALL 0xD1 bit6 = 0), which
               overrides the stored VOUT_COMMAND (0x0CCD -> 0x0CC9), leaves the
               rail off and drops the 0x4F rail address (measured 2027-01-02).
               -ForceNvmVerify overrides the guard (expects a 12 V power cycle).
  -GoldenDir   default golden/ next to this script
  -LogDir      default <repo>\results\pmbus
  -Pullups     enable adapter 2.2k pull-ups (default OpenDrain / off)

  Exit code: 0 = all PASS, 1 = verification FAIL, 2 = setup/bus error.

.EXAMPLE
  .\program_som.ps1 -VerifyOnly          # is this SOM programmed like golden?
  .\program_som.ps1                      # program a new SOM + store + verify
  .\program_som.ps1 -Force               # full rewrite + store + verify
  .\program_som.ps1 -KeepOutputs         # rewrite without rail off/on
#>
param(
    [string]$GoldenDir = "",
    [switch]$VerifyOnly,
    [switch]$DryRun,
    [switch]$NoStore,
    [switch]$VerifyNvm,
    [switch]$ForceNvmVerify,
    [switch]$Force,
    [switch]$KeepOutputs,
    [int]$TimeoutMs = 3000,
    [string]$LogDir = "",
    [switch]$Pullups
)

$ErrorActionPreference = "Stop"

# ---- 32-bit relaunch (TIDP.SAA.dll loads the x86 USB2GPIOv2.dll) -----------
if ([Environment]::Is64BitProcess) {
    $ps32 = Join-Path $env:WINDIR "SysWOW64\WindowsPowerShell\v1.0\powershell.exe"
    if (-not (Test-Path $ps32)) { throw "32-bit PowerShell not found at $ps32" }
    $argList = @("-NoProfile", "-ExecutionPolicy", "Bypass", "-File", "`"$PSCommandPath`"")
    foreach ($k in $PSBoundParameters.Keys) {
        $v = $PSBoundParameters[$k]
        if ($v -is [switch]) { if ($v.IsPresent) { $argList += "-$k" } }
        else { $argList += "-$k"; $argList += "$v" }
    }
    & $ps32 @argList
    exit $LASTEXITCODE
}

. (Join-Path $PSScriptRoot "pmbus_common.ps1")

$REPO_ROOT = Split-Path (Split-Path $PSScriptRoot -Parent) -Parent
if ($GoldenDir -eq "") { $GoldenDir = Join-Path $PSScriptRoot "golden" }
if ($LogDir -eq "") { $LogDir = Join-Path $REPO_ROOT "results\pmbus" }

$script:Ts = Get-Date -Format "yyyyMMdd_HHmmss"
$script:Log = New-Object System.Collections.Generic.List[string]
$script:Fail = 0
$script:Warn = 0
$script:Wrote = 0
$script:Checked = 0

$logFile = Join-Path $LogDir ("som_program_{0}.log" -f $script:Ts)
$bakDir = Join-Path $LogDir ("backup_{0}" -f $script:Ts)

function Write-Log([string]$msg, [string]$color = "Gray") {
    $script:Log.Add($msg)
    Write-Host $msg -ForegroundColor $color
}

function Read-AllEntries($a, [int]$addr, $entries) {
    # returns list of { E (golden entry), Code, Width, Want, Cur (int or $null), Writable }
    $res = New-Object System.Collections.Generic.List[object]
    $curPage = -1
    foreach ($e in $entries) {
        $pg = [int]$e.page
        if ($pg -ne $curPage) {
            if (-not (Set-Page $a $addr $pg)) { throw ("0x{0:X2}: PAGE {1} select failed" -f $addr, $pg) }
            $curPage = $pg
        }
        $code = [int](ConvertTo-Byte ([string]$e.code))
        $width = [int]$e.width
        $cur = Read-RegValue $a $addr $width $code
        $want = ConvertTo-HexVal ([string]$e.value)
        $writable = $true
        $wprop = $e.PSObject.Properties['writable']
        if ($null -ne $wprop) { $writable = [bool]$wprop.Value }
        $res.Add([pscustomobject]@{ E = $e; Code = $code; Width = $width; Want = $want; Cur = $cur; Writable = $writable })
    }
    return $res
}

$adapter = $null
$exitCode = 0

try {
    if (-not (Test-Path $GoldenDir)) { throw "golden dir not found: $GoldenDir" }
    $files = @(Get-ChildItem -Path $GoldenDir -Filter "ANZVP1202SOM_*.json" | Sort-Object Name)
    if ($files.Count -eq 0) { throw ("no golden files ANZVP1202SOM_*.json in {0}" -f $GoldenDir) }
    $regMap = Get-Content -Raw -Encoding UTF8 -Path (Join-Path $GoldenDir "register_map.json") | ConvertFrom-Json
    if (-not (Test-Path $LogDir)) { New-Item -ItemType Directory -Path $LogDir -Force | Out-Null }

    $mode = "PROGRAM + STORE + VERIFY"
    if ($DryRun) { $mode = "DRY-RUN (no writes)" }
    elseif ($VerifyOnly) { $mode = "VERIFY-ONLY (read-only)" }
    Write-Log ("ANZVP1202SOM PMBus SOM programmer   {0}   {1}" -f $mode, (Get-Date -Format s)) "White"
    Write-Log ("golden  : {0}  ({1} devices)" -f $GoldenDir, $files.Count) "Gray"
    if ($VerifyNvm -and -not ($DryRun -or $VerifyOnly)) {
        Write-Log "NOTE: -VerifyNvm issues RESTORE_USER_ALL: the LTM4681 channels switch off and soft-start again." "Yellow"
    }

    $adapter = Connect-Adapter ([bool]$Pullups)

    foreach ($f in $files) {
        $g = Get-Content -Raw -Encoding UTF8 -Path $f.FullName | ConvertFrom-Json
        $addr = [int](ConvertTo-Byte ([string]$g.address))
        $kind = [string]$g.kind
        $label = "0x{0:X2}" -f $addr
        $entries = @($g.registers)
        $progEntries = @($entries | Where-Object { $_.program -and $null -ne $_.value })
        $captureOnly = @($entries | Where-Object { (-not $_.program) -and $null -ne $_.value })

        Write-Log "" "Gray"
        Write-Log ("=== {0} {1}  mux ch{2}  ({3} registers, {4} programmable) ===" -f $kind, $label, $g.mux_channel, $entries.Count, $progEntries.Count) "Cyan"

        $st = Select-Mux $adapter ([int]$g.mux_channel)
        if (-not (Is-Success $st)) {
            Write-Log ("  mux ch{0} select failed: {1} -> device skipped" -f $g.mux_channel, $st) "Red"
            $script:Fail++
            continue
        }
        $rev = Read-ByteVal $adapter $addr 0x98
        if ($null -eq $rev) {
            Write-Log ("  no ACK at {0} -> device skipped" -f $label) "Red"
            $script:Fail++
            continue
        }
        $revWant = [int](ConvertTo-Byte ([string]$g.pmbus_revision))
        if ($rev -ne $revWant) {
            Write-Log ("  PMBUS_REVISION 0x{0:X2} != golden 0x{1:X2} -> wrong part, device skipped" -f $rev, $revWant) "Red"
            $script:Fail++
            continue
        }
        if ([string]$g.mfr_model -ne "") {
            $model = Get-MfrModel $adapter $addr
            if ($model -ne [string]$g.mfr_model) {
                Write-Log ("  MFR_MODEL '{0}' != golden '{1}' -> wrong part, device skipped" -f $model, $g.mfr_model) "Red"
                $script:Fail++
                continue
            }
        }

        # ---- 1) survey: read everything, compare with golden ----------------
        $survey = @(Read-AllEntries $adapter $addr $progEntries)
        $diffs = @($survey | Where-Object { $null -eq $_.Cur -or $_.Cur -ne $_.Want })
        $needWrite = ($diffs.Count -gt 0) -or $Force

        Write-Log ("  survey  : {0} registers read, {1} match, {2} differ" -f $survey.Count, ($survey.Count - $diffs.Count), $diffs.Count)
        if ($diffs.Count -gt 0 -and ($DryRun -or $VerifyOnly)) {
            foreach ($x in $diffs) {
                $curStr = "read failed"; if ($null -ne $x.Cur) { $curStr = Format-RegValue $x.Cur $x.Width }
                Write-Log ("    DIFF page {0} {1} {2,-26} want {3} got {4}" -f $x.E.page, $x.E.code, $x.E.name, (Format-RegValue $x.Want $x.Width), $curStr) "Yellow"
            }
        }

        # ---- 2) backup before writing ---------------------------------------
        if ($needWrite -and -not ($DryRun -or $VerifyOnly)) {
            $spec = $script:SOM_DEVICES | Where-Object { [int]$_.Address -eq $addr } | Select-Object -First 1
            if ($null -ne $spec) {
                $bak = Read-DeviceConfig $adapter $spec $regMap ("pre-program backup " + $script:Ts)
                if (-not (Test-Path $bakDir)) { New-Item -ItemType Directory -Path $bakDir -Force | Out-Null }
                $bakFile = Join-Path $bakDir $f.Name
                [IO.File]::WriteAllText($bakFile, ($bak | ConvertTo-Json -Depth 8), (New-Object System.Text.UTF8Encoding($false)))
                Write-Log ("  backup  : {0}" -f $bakFile)
            }
        }

        # ---- 3) program ------------------------------------------------------
        $wrote = 0
        if (-not ($DryRun -or $VerifyOnly)) {
            if ($needWrite) {
                $safe = -not $KeepOutputs
                $curPage = -1

                # 3a) switch OFF the rails the golden image says must be ON
                if ($safe) {
                    foreach ($x in $survey) {
                        if ($x.Code -ne 0x01) { continue }
                        if (($x.Want -band 0x80) -eq 0) { continue }
                        if ($null -eq $x.Cur -or (($x.Cur -band 0x80) -eq 0)) { continue }
                        if ([int]$x.E.page -ne $curPage) { [void](Set-Page $adapter $addr ([int]$x.E.page)); $curPage = [int]$x.E.page }
                        if (-not (Wait-Ready $adapter $addr $kind $TimeoutMs)) { Write-Log ("  MFR_COMMON not ready within {0} ms before OUTPUT OFF" -f $TimeoutMs) "Yellow" }
                        $ok = Write-RegValue $adapter $addr 1 0x01 0x00
                        Write-Log ("  OUTPUT OFF  page {0} OPERATION: 0x{1:X2} -> 0x00  {2}" -f $x.E.page, $x.Cur, $(if ($ok) { "OK" } else { "NACK" })) $(if ($ok) { "DarkGray" } else { "Red" })
                        if (-not $ok) { $script:Fail++ }
                    }
                    Start-Sleep -Milliseconds 150
                    $curPage = -1
                }

                # 3b) write registers (ascending code order per page, as in golden)
                foreach ($x in $survey) {
                    if ($safe -and $x.Code -eq 0x01 -and (($x.Want -band 0x80) -ne 0)) { continue }   # 3c
                    if (-not $Force -and $null -ne $x.Cur -and $x.Cur -eq $x.Want) { continue }
                    $curStr = "read failed"; if ($null -ne $x.Cur) { $curStr = Format-RegValue $x.Cur $x.Width }
                    if (-not $x.Writable) {
                        # device rejects writes to this command (e.g. LTM4681 0xF7
                        # MFR_ICHIP_CAL_GAIN -> NACK + STATUS_CML 0x40); verify only
                        $col = "DarkGray"; if ($null -eq $x.Cur -or $x.Cur -ne $x.Want) { $col = "Yellow"; $script:Warn++ }
                        Write-Log ("  SKIP   page {0} {1} {2,-26}: read-only on silicon, golden {3} current {4}" -f $x.E.page, $x.E.code, $x.E.name, (Format-RegValue $x.Want $x.Width), $curStr) $col
                        continue
                    }
                    if ([int]$x.E.page -ne $curPage) { [void](Set-Page $adapter $addr ([int]$x.E.page)); $curPage = [int]$x.E.page }
                    if (-not (Wait-Ready $adapter $addr $kind $TimeoutMs)) { Write-Log ("  MFR_COMMON not ready within {0} ms before write" -f $TimeoutMs) "Yellow" }
                    $ok = Write-RegValue $adapter $addr $x.Width $x.Code $x.Want
                    $retries = 0
                    if (-not $ok) {
                        # LTM4681 FREQUENCY_SWITCH (0x33) / MFR_PWM_CONFIG (0xF5) are only
                        # accepted once the channel is really in the OFF state: a write right
                        # after OUTPUT OFF can NACK and latch BUSY.  Retry a few times.
                        while (-not $ok -and $retries -lt 5) {
                            $retries++
                            Start-Sleep -Milliseconds 60
                            [void](Send-PmbusByte $adapter $addr 0x03)   # CLEAR_FAULTS
                            [void](Wait-Ready $adapter $addr $kind $TimeoutMs)
                            $ok = Write-RegValue $adapter $addr $x.Width $x.Code $x.Want
                        }
                    }
                    if ($ok) {
                        $note = ""; if ($retries -gt 0) { $note = (" (accepted on retry {0})" -f $retries) }
                        Write-Log ("  WRITE  page {0} {1} {2,-26}: {3} -> {4}  OK{5}" -f $x.E.page, $x.E.code, $x.E.name, $curStr, (Format-RegValue $x.Want $x.Width), $note) "Gray"
                        $wrote++
                    } else {
                        $rb = Read-RegValue $adapter $addr $x.Width $x.Code
                        if ($null -ne $rb -and $rb -eq $x.Want) {
                            Write-Log ("  WRITE  page {0} {1} {2,-26}: {3} -> {4}  NACK, readback already matches golden" -f $x.E.page, $x.E.code, $x.E.name, $curStr, (Format-RegValue $x.Want $x.Width)) "Yellow"
                        } else {
                            Write-Log ("  WRITE  page {0} {1} {2,-26}: {3} -> {4}  NACK" -f $x.E.page, $x.E.code, $x.E.name, $curStr, (Format-RegValue $x.Want $x.Width)) "Red"
                            $script:Fail++
                        }
                    }
                }

                # 3c) switch the rails back ON with the golden OPERATION value
                if ($safe) {
                    $curPage = -1
                    foreach ($x in $survey) {
                        if ($x.Code -ne 0x01) { continue }
                        if (($x.Want -band 0x80) -eq 0) { continue }
                        if ([int]$x.E.page -ne $curPage) { [void](Set-Page $adapter $addr ([int]$x.E.page)); $curPage = [int]$x.E.page }
                        if (-not (Wait-Ready $adapter $addr $kind $TimeoutMs)) { Write-Log ("  MFR_COMMON not ready within {0} ms before OUTPUT ON" -f $TimeoutMs) "Yellow" }
                        $ok = Write-RegValue $adapter $addr 1 0x01 $x.Want
                        Write-Log ("  OUTPUT ON   page {0} OPERATION -> 0x{1:X2}  {2}" -f $x.E.page, $x.Want, $(if ($ok) { "OK" } else { "NACK" })) $(if ($ok) { "DarkGray" } else { "Red" })
                        if ($ok) { $wrote++ } else { $script:Fail++ }
                    }
                }

                # 3d) STORE_USER_ALL
                if ($wrote -gt 0 -or $Force) {
                    if ($NoStore) {
                        Write-Log "  -NoStore: registers written are volatile (lost on power cycle)" "Yellow"
                    } else {
                        [void](Wait-Ready $adapter $addr $kind $TimeoutMs)
                        $swStore = [Diagnostics.Stopwatch]::StartNew()
                        $ok = Send-PmbusByte $adapter $addr 0x15
                        if (-not $ok) {
                            Write-Log "  STORE_USER_ALL (0x15): NACK" "Red"
                            $script:Fail++
                        } else {
                            $ready = Wait-Ready $adapter $addr $kind 10000
                            if ($ready) {
                                Write-Log ("  STORE_USER_ALL (0x15): accepted, busy cleared after {0} ms" -f $swStore.ElapsedMilliseconds) "Green"
                            } else {
                                Write-Log ("  STORE_USER_ALL (0x15): still busy after {0} ms" -f $swStore.ElapsedMilliseconds) "Red"
                                $script:Fail++
                            }
                        }
                    }
                }

                # 3e) optional NVM proof
                if ($VerifyNvm) {
                    if ($kind -eq "LTM4681" -and -not $ForceNvmVerify) {
                        Write-Log "  RESTORE_USER_ALL (0x16): SKIPPED for LTM4681 - MFR_CONFIG_ALL bit6=0 makes the part re-read the resistor-config pins on restore, overriding the stored configuration and dropping the 0x4F rail address. Use -ForceNvmVerify to override (needs a 12 V power cycle afterwards)." "Yellow"
                        $script:Warn++
                    } else {
                    [void](Wait-Ready $adapter $addr $kind $TimeoutMs)
                    $ok = Send-PmbusByte $adapter $addr 0x16
                    if (-not $ok) {
                        Write-Log "  RESTORE_USER_ALL (0x16): NACK" "Red"
                        $script:Fail++
                    } else {
                        $ready = Wait-Ready $adapter $addr $kind 5000
                        Start-Sleep -Milliseconds 300
                        Write-Log ("  RESTORE_USER_ALL (0x16): NVM reloaded (ready={0})" -f $ready) $(if ($ready) { "Green" } else { "Red" })
                        if (-not $ready) { $script:Fail++ }
                    }
                    }
                }

                # clear latched status so the STATUS check below is meaningful
                [void](Send-PmbusByte $adapter $addr 0x03)
                Start-Sleep -Milliseconds 30
            } else {
                Write-Log "  configuration already matches the golden image - nothing written" "DarkGray"
            }
        }

        # ---- 4) verify -------------------------------------------------------
        if ($DryRun -or $VerifyOnly) {
            $after = $survey
        } else {
            $after = @(Read-AllEntries $adapter $addr $progEntries)
        }
        $mism = @($after | Where-Object { $null -eq $_.Cur -or $_.Cur -ne $_.Want })
        foreach ($m in $mism) {
            $curStr = "read failed"; if ($null -ne $m.Cur) { $curStr = Format-RegValue $m.Cur $m.Width }
            Write-Log ("  MISMATCH page {0} {1} {2,-26} want {3} got {4}" -f $m.E.page, $m.E.code, $m.E.name, (Format-RegValue $m.Want $m.Width), $curStr) "Red"
            $script:Fail++
        }
        $script:Checked += $after.Count
        $verdict = "PASS"
        if ($mism.Count -gt 0) { $verdict = "FAIL" }

        # capture-only registers: report only
        foreach ($c in $captureOnly) {
            $pg = [int]$c.page
            $code = [int](ConvertTo-Byte ([string]$c.code))
            if ($null -eq (Set-Page $adapter $addr $pg)) { continue }
            $cur = Read-RegValue $adapter $addr ([int]$c.width) $code
            $want = ConvertTo-HexVal ([string]$c.value)
            if ($null -eq $cur -or $cur -ne $want) {
                $curStr = "read failed"; if ($null -ne $cur) { $curStr = Format-RegValue $cur ([int]$c.width) }
                Write-Log ("  info  page {0} {1} {2,-26} golden {3} current {4}  ({5})" -f $pg, $c.code, $c.name, (Format-RegValue $want ([int]$c.width)), $curStr, $c.note) "DarkGray"
            }
        }

        # rail voltage + status per page (only pages with VOUT_COMMAND in golden)
        foreach ($p in @($g.pages)) {
            $pg = [int]$p.page
            $vc = @($progEntries | Where-Object { [int]$_.page -eq $pg -and $_.code -eq "0x21" })[0]
            $op = @($progEntries | Where-Object { [int]$_.page -eq $pg -and $_.code -eq "0x01" })[0]
            if ($null -eq $vc -or $null -eq $op) { continue }
            $wantOn = (((ConvertTo-HexVal ([string]$op.value)) -band 0x80) -ne 0)
            if ($null -eq (Set-Page $adapter $addr $pg)) { continue }
            $sb = Read-ByteVal $adapter $addr 0x78
            $sw = Read-WordVal $adapter $addr 0x79
            $swStr = "STATUS_BYTE=0x{0:X2}" -f $sb
            if ($null -ne $sw) { $swStr += (" STATUS_WORD=0x{0:X4}" -f $sw) }
            if (-not $wantOn) {
                Write-Log ("  page {0}: rail OFF by design  ({1})" -f $pg, $swStr) "DarkGray"
                continue
            }
            $vmMode = [int](ConvertTo-Byte ([string]$p.vout_mode))
            $exp = Get-VoutExponent $vmMode
            $target = (ConvertTo-HexVal ([string]$vc.value)) * [Math]::Pow(2.0, $exp)
            $ro = $null; $vTxt = "read failed"; $vOk = $false
            for ($try = 0; $try -lt 20; $try++) {
                $ro = Read-WordVal $adapter $addr 0x8B
                if ($null -ne $ro) {
                    $v = $ro * [Math]::Pow(2.0, $exp)
                    $pct = (($v - $target) / $target) * 100.0
                    $vTxt = ("{0:N4} V ({1:+0.00;-0.00}% vs {2:N4} V)" -f $v, $pct, $target)
                    $vOk = ([Math]::Abs($pct) -le 2.5)
                    if ($vOk) { break }
                }
                Start-Sleep -Milliseconds 75
            }
            if (-not $vOk) { $script:Fail++ }
            Write-Log ("  page {0}: READ_VOUT {1}  {2}" -f $pg, $vTxt, $(if ($vOk) { "PASS" } else { "FAIL" })) $(if ($vOk) { "Green" } else { "Red" })
            if ($null -ne $sb) {
                if (($sb -band 0x40) -ne 0) {
                    Write-Log ("  page {0}: rail is OFF but golden says ON  ({1})  FAIL" -f $pg, $swStr) "Red"
                    $script:Fail++
                } elseif (($sb -band 0x3E) -ne 0) {
                    Write-Log ("  page {0}: STATUS fault bits set  ({1})  WARN" -f $pg, $swStr) "Yellow"
                    $script:Warn++
                }
            }
        }

        Write-Log ("  result  : {0}  ({1} registers verified, {2} written, {3} mismatch)" -f $verdict, $after.Count, $wrote, $mism.Count) $(if ($verdict -eq "PASS") { "Green" } else { "Red" })
        $script:Wrote += $wrote
    }

    [void](Select-Mux $adapter -1)
}
catch {
    Write-Log ("ERROR: " + $_.Exception.Message) "Red"
    $exitCode = 2
}
finally {
    if ($null -ne $adapter) { try { [void](Select-Mux $adapter -1) } catch { } }

    Write-Log "" "Gray"
    Write-Log ("total   : {0} registers checked, {1} written, {2} FAIL, {3} WARN" -f $script:Checked, $script:Wrote, $script:Fail, $script:Warn) "White"
    if ($exitCode -eq 2) {
        Write-Log "RESULT  : ERROR (setup/bus problem)" "Red"
    } elseif ($script:Fail -gt 0) {
        Write-Log "RESULT  : FAIL" "Red"
        if ($exitCode -eq 0) { $exitCode = 1 }
    } else {
        Write-Log "RESULT  : PASS - SOM configuration matches the golden image" "Green"
    }

    try {
        if (-not (Test-Path $LogDir)) { New-Item -ItemType Directory -Path $LogDir -Force | Out-Null }
        if ($script:Log.Count -gt 0) {
            [IO.File]::WriteAllLines($logFile, $script:Log)
            Write-Host ("log     : {0}" -f $logFile) -ForegroundColor Gray
        }
    } catch {
        Write-Host ("could not write log file: " + $_.Exception.Message) -ForegroundColor Yellow
    }
}
exit $exitCode
