<#
.SYNOPSIS
  Program AND verify the ANZVP1202SOM PMBus regulators (LTM4673 @ 0x5C,
  LTM4681 @ 0x41 / 0x4F) through the TI USB-TO-GPIO2 adapter.

.DESCRIPTION
  Target set lives in regulator_targets.json next to this script.

  Default action = program + verify:
    1. connect adapter (2.2k pull-ups), select the SOM mux channel per device
    2. read the current configuration -> results/pmbus/pmbus_backup_<ts>.txt
       (contains ready-to-run restore commands for pmbus.ps1)
    3. per target page: wait for MFR_COMMON ready, write VOUT_COMMAND (0x21) and
       OPERATION (0x01) only when the value differs from the target
    4. STORE_USER_ALL (0x15) + poll MFR_COMMON until not busy (unless -NoStore)
    5. verify: VOUT_MODE, VOUT_COMMAND read-back == target mantissa, READ_VOUT
       within tolerance, OPERATION, OV/UV window, TON_MAX, STATUS, MFR_MODEL
    6. PASS/FAIL report + log in results/pmbus/

  -VerifyOnly : no writes at all (read-only configuration check)
  -DryRun     : reads + prints the plan, writes nothing
  -NoStore    : write volatile registers only, skip STORE_USER_ALL
  -VerifyNvm  : after STORE, issue RESTORE_USER_ALL (0x16) and re-verify the
                read-back, proving what is in NVM equals the target.
                NOTE: RESTORE_USER_ALL on LTM4681 switches both channels off,
                reloads NVM and soft-starts them again -> the SOM rails glitch.
  -Force      : write VOUT_COMMAND/OPERATION even when they already match, and
                STORE even when nothing differed
  -Pullups    : enable the adapter's 2.2k pull-ups (default: OpenDrain / off).
                On ANZVP1202SOM the board's own 4.99k pull-ups are used; the
                adapter pull-ups make every regulator NACK.
  -Targets    : target JSON (default regulator_targets.json next to this script)
  -LogDir     : log/backup directory (default <repo>\results\pmbus)
  -TimeoutMs  : MFR_COMMON poll timeout per wait (default 3000 ms)

  Exit code: 0 = every check PASS, 1 = verification FAIL, 2 = setup/bus error.

.EXAMPLE
  .\program_regulators.ps1 -VerifyOnly
  .\program_regulators.ps1 -DryRun
  .\program_regulators.ps1
  .\program_regulators.ps1 -NoStore
  .\program_regulators.ps1 -VerifyNvm
#>
param(
    [switch]$DryRun,
    [switch]$VerifyOnly,
    [switch]$NoStore,
    [switch]$VerifyNvm,
    [switch]$Force,
    [string]$Targets = "",
    [string]$LogDir = "",
    [int]$TimeoutMs = 3000,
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

$FUSION_BIN = "C:\Program Files (x86)\Texas Instruments\Fusion Digital Power Designer\bin"
$MUX_SOM = 0x70
$REPO_ROOT = Split-Path (Split-Path $PSScriptRoot -Parent) -Parent

if ($Targets -eq "") { $Targets = Join-Path $PSScriptRoot "regulator_targets.json" }
if ($LogDir -eq "") { $LogDir = Join-Path $REPO_ROOT "results\pmbus" }

$script:Ts = Get-Date -Format "yyyyMMdd_HHmmss"
$script:Log = New-Object System.Collections.Generic.List[string]
$script:Rows = New-Object System.Collections.Generic.List[object]
$script:Summary = New-Object System.Collections.Generic.List[string]
$script:Backup = New-Object System.Collections.Generic.List[string]
$script:Pass = 0
$script:Warn = 0
$script:Fail = 0
$script:Wrote = $false

# ---------------------------------------------------------------- helpers ---
function Write-Log([string]$msg, [string]$color = "Gray") {
    $script:Log.Add($msg)
    Write-Host $msg -ForegroundColor $color
}

function ConvertTo-Byte([string]$s) {
    $t = $s.Trim()
    if ($t -match '^0[xX]') { $t = $t.Substring(2) }
    return [byte][Convert]::ToInt32($t, 16)
}

function Is-Success($st) { return ("$st" -eq "Success") }

function Get-VoutExponent([int]$mode) {
    # VOUT_MODE low 5 bits = signed LINEAR16 exponent (0x13 -> -13, 0x14 -> -12)
    $exp = $mode -band 0x1F
    if ($exp -ge 16) { $exp -= 32 }
    return $exp
}

function ConvertTo-Mantissa([double]$volts, [int]$exp) {
    return [int][Math]::Floor(($volts / [Math]::Pow(2.0, $exp)) + 0.5)
}

function ConvertTo-Linear11([double]$v) {
    # LINEAR11: bits[15:11] signed exponent, bits[10:0] signed mantissa
    if ($v -le 0.0) { return 0x8000 }
    $exp = [int][Math]::Floor([Math]::Log($v, 2.0)) - 9
    $mant = [int][Math]::Floor(($v / [Math]::Pow(2.0, $exp)) + 0.5)
    if ($mant -gt 1023) {
        $exp += 1
        $mant = [int][Math]::Floor(($v / [Math]::Pow(2.0, $exp)) + 0.5)
    }
    $e = $exp -band 0x1F
    return ((($e -shl 11) -bor ($mant -band 0x7FF)) -band 0xFFFF)
}

function ConvertFrom-Linear11([int]$w) {
    $e = ($w -shr 11) -band 0x1F
    if ($e -ge 16) { $e -= 32 }
    $m = $w -band 0x7FF
    if ($m -ge 1024) { $m -= 2048 }
    return ($m * [Math]::Pow(2.0, $e))
}

function Connect-Adapter {
    Add-Type -Path (Join-Path $FUSION_BIN "TIDP.SAA.dll")
    $n = [TIDP.SAA.SMBusAdapter]::Discover()
    if ($n -lt 1) { throw "No TI USB2GPIO adapter found (is it plugged in?)" }
    $a = [TIDP.SAA.SMBusAdapter]::Adapters[0]
    Write-Log ("adapter : " + $a.ToString() + "  fw=" + $a.Version) "Gray"
    if ($Pullups) {
        # Opt-in only: on ANZVP1202SOM the adapter's 2.2k pull-ups make every
        # regulator NACK (board has its own 4.99k pull-ups) -> keep OpenDrain.
        $rv = [TIDP.SAA.SMBusAdapter+ResistorValue]::Ohm22k
        $st = $a.Set_Pull_Ups($rv, $rv, $rv)
    } else {
        $rv0 = [TIDP.SAA.SMBusAdapter+ResistorValue]::OpenDrain
        $st = $a.Set_Pull_Ups($rv0, $rv0, $rv0)
    }
    $p = $a.Get_Pull_Ups()
    Write-Log ("pullups : CLK=" + $p.Clock + " DATA=" + $p.Data + " ALERT=" + $p.Alert + " (" + $st + ")") "Gray"
    return $a
}

function Select-Mux($a, [int]$ch) {
    # TCA9546 @ 0x70: control register = one byte, bit n = channel n.
    # Do NOT use the adapter's Send_Byte() here: measured on this board, the
    # byte does not land in the control register (device visibility followed a
    # garbled decode).  A raw write [addr<<1, value] decodes exactly as
    # expected: 0x02 -> ch1 (LTM4681 0x41/0x4F), 0x04 -> ch2 (LTM4673 0x5C),
    # 0x06 -> both, 0x00 -> none.
    if ($ch -lt 0) { $val = 0x00 } else { $val = (1 -shl $ch) -band 0x0F }
    $bytes = [byte[]]@([byte](($MUX_SOM -shl 1) -band 0xFF), [byte]$val)
    return $a.I2C_Write_Generic($bytes)
}

function Read-ByteVal($a, [int]$addr, [int]$reg) {
    $b = [byte]0
    $st = $a.Read_Byte([byte]$addr, [byte]$reg, [ref]$b)
    if (Is-Success $st) { return [int]$b }
    return $null
}

function Read-WordVal($a, [int]$addr, [int]$reg) {
    $hi = [byte]0; $lo = [byte]0
    $st = $a.Read_Word([byte]$addr, [byte]$reg, [ref]$hi, [ref]$lo)
    if (Is-Success $st) { return (([int]$hi -shl 8) -bor [int]$lo) }
    return $null
}

function Write-ByteVal($a, [int]$addr, [int]$reg, [int]$val) {
    $st = $a.Write_Byte([byte]$addr, [byte]$reg, [byte]($val -band 0xFF))
    return (Is-Success $st)
}

function Write-WordVal($a, [int]$addr, [int]$reg, [int]$val) {
    $st = $a.Write_Word([byte]$addr, [byte]$reg, [byte](($val -shr 8) -band 0xFF), [byte]($val -band 0xFF))
    return (Is-Success $st)
}

function Send-PmbusByte($a, [int]$addr, [int]$reg) {
    $st = $a.Send_Byte([byte]$addr, [byte]$reg)
    return (Is-Success $st)
}

function Wait-Ready($a, [int]$addr, [string]$kind, [int]$timeoutMs) {
    # MFR_COMMON (0xEF) handshake:
    #   LTM4681: bit6 not busy, bit5 calc not pending, bit4 outputs not in transition -> mask 0x70
    #   LTM4673: bit6 not busy (bits 5:2 always read 1)                             -> mask 0x78
    $mask = 0x78
    if ($kind -eq "LTM4681") { $mask = 0x70 }
    $sw = [Diagnostics.Stopwatch]::StartNew()
    while ($sw.ElapsedMilliseconds -lt $timeoutMs) {
        $v = Read-ByteVal $a $addr 0xEF
        if ($null -ne $v -and (($v -band $mask) -eq $mask)) { return $true }
        Start-Sleep -Milliseconds 5
    }
    return $false
}

function Add-Row([string]$dev, [string]$pg, [string]$rail, [string]$check,
                 [string]$expected, [string]$actual, [string]$verdict) {
    $r = [pscustomobject]@{ Dev = $dev; Pg = $pg; Rail = $rail; Check = $check
                            Expected = $expected; Actual = $actual; Verdict = $verdict }
    $script:Rows.Add($r)
    switch ($verdict) {
        "PASS" { $script:Pass++ ; $c = "Green" }
        "FAIL" { $script:Fail++ ; $c = "Red" }
        "WARN" { $script:Warn++ ; $c = "Yellow" }
        default { $c = "DarkGray" }
    }
    Write-Log ("{0,-5} {1,-2} {2,-18} {3,-16} exp={4,-28} got={5,-28} {6}" -f `
        $dev, $pg, $rail, $check, $expected, $actual, $verdict) $c
}

function Get-PageVerdict([int]$startIdx) {
    $verdict = "PASS"
    for ($i = $startIdx; $i -lt $script:Rows.Count; $i++) {
        $v = $script:Rows[$i].Verdict
        if ($v -eq "FAIL") { return "FAIL" }
        if ($v -eq "WARN") { $verdict = "WARN" }
    }
    return $verdict
}

# ------------------------------------------------------------------- main ---
$logFile = Join-Path $LogDir ("pmbus_program_{0}.log" -f $script:Ts)
$bakFile = Join-Path $LogDir ("pmbus_backup_{0}.txt" -f $script:Ts)
$adapter = $null
$exitCode = 0

try {
    if (-not (Test-Path $Targets)) { throw "target file not found: $Targets" }
    if (-not (Test-Path $LogDir)) { New-Item -ItemType Directory -Path $LogDir -Force | Out-Null }

    $cfg = Get-Content -Raw -Encoding UTF8 -Path $Targets | ConvertFrom-Json
    $tolPct = 2.5
    if ($null -ne $cfg.vout_tolerance_pct) { $tolPct = [double]$cfg.vout_tolerance_pct }

    $mode = "PROGRAM+VERIFY"
    if ($DryRun) { $mode = "DRY-RUN (no writes)" }
    elseif ($VerifyOnly) { $mode = "VERIFY-ONLY (read-only)" }
    Write-Log ("ANZVP1202SOM PMBus regulator {0}   {1}" -f $mode, (Get-Date -Format s)) "White"
    Write-Log ("targets : {0}" -f $Targets) "Gray"
    Write-Log ("tol     : +/-{0}% on READ_VOUT" -f $tolPct) "Gray"
    if ($VerifyNvm -and -not ($DryRun -or $VerifyOnly)) {
        Write-Log "NOTE: -VerifyNvm issues RESTORE_USER_ALL: the LTM4681 channels switch off and soft-start again." "Yellow"
    }

    $adapter = Connect-Adapter

    # ---------------- backup current configuration (always, read-only) ------
    $script:Backup.Add("# ANZVP1202SOM PMBus regulator backup  $($script:Ts)")
    $script:Backup.Add("# Restore one register with:  .\pmbus.ps1 write -Addr <addr> -Page <n> -Reg <reg> -Data <hex>")
    $script:Backup.Add("# then store with:            .\pmbus.ps1 store -Addr <addr>")
    $anyDevice = $false
    foreach ($dev in @($cfg.devices)) {
        $addr = [int](ConvertTo-Byte ([string]$dev.address))
        $st = Select-Mux $adapter ([int]$dev.mux_channel)
        if (-not (Is-Success $st)) { continue }
        if ($null -eq (Read-ByteVal $adapter $addr 0x98)) { continue }
        $anyDevice = $true
        foreach ($pg in @($dev.pages)) {
            $page = [int]$pg.page
            if (-not (Write-ByteVal $adapter $addr 0x00 $page)) { continue }
            $m = Read-ByteVal $adapter $addr 0x20
            $vc = Read-WordVal $adapter $addr 0x21
            $op = Read-ByteVal $adapter $addr 0x01
            $tn = Read-WordVal $adapter $addr 0x62
            $ov = Read-WordVal $adapter $addr 0x40
            $uv = Read-WordVal $adapter $addr 0x44
            $rv = Read-WordVal $adapter $addr 0x8B
            $script:Backup.Add(("# 0x{0:X2} page {1} ({2}): VOUT_MODE={3} VOUT_COMMAND={4} OPERATION={5} TON_MAX={6} OV={7} UV={8} READ_VOUT={9}" -f `
                $addr, $page, $pg.rail,
                $(if ($null -eq $m) { "??" } else { "0x{0:X2}" -f $m }),
                $(if ($null -eq $vc) { "????" } else { "0x{0:X4}" -f $vc }),
                $(if ($null -eq $op) { "??" } else { "0x{0:X2}" -f $op }),
                $(if ($null -eq $tn) { "????" } else { "0x{0:X4}" -f $tn }),
                $(if ($null -eq $ov) { "????" } else { "0x{0:X4}" -f $ov }),
                $(if ($null -eq $uv) { "????" } else { "0x{0:X4}" -f $uv }),
                $(if ($null -eq $rv) { "????" } else { "0x{0:X4}" -f $rv })))
            if ($null -ne $vc) {
                $script:Backup.Add((".\pmbus.ps1 write -Addr 0x{0:X2} -Page {1} -Reg 0x21 -Data {2:X4}" -f $addr, $page, $vc))
            }
            if ($null -ne $op) {
                $script:Backup.Add((".\pmbus.ps1 write -Addr 0x{0:X2} -Page {1} -Reg 0x01 -Data {2:X2}" -f $addr, $page, $op))
            }
        }
    }
    [void](Select-Mux $adapter -1)
    if (-not $anyDevice) {
        throw "no regulator answered (SOM mux 0x70 NACK). Check board 12V power and adapter wiring J2.9->J8.1 SCL, J2.10->J8.2 SDA, J2.6->J8.3 GND."
    }

    # ---------------- per device: program -----------------------------------
    foreach ($dev in @($cfg.devices)) {
        $addr = [int](ConvertTo-Byte ([string]$dev.address))
        $kind = [string]$dev.kind
        $devLabel = "0x{0:X2}" -f $addr
        $vmMode = [int](ConvertTo-Byte ([string]$dev.vout_mode))
        $vmExp = Get-VoutExponent $vmMode
        $ch = [int]$dev.mux_channel

        Write-Log "" "Gray"
        Write-Log ("=== {0}  addr {1}  mux ch{2}  expected VOUT_MODE 0x{3:X2} (2^{4} V/LSB) ===" -f $dev.name, $devLabel, $ch, $vmMode, $vmExp) "Cyan"

        $st = Select-Mux $adapter $ch
        if (-not (Is-Success $st)) {
            Add-Row $devLabel "-" "-" "MUX" ("ch{0} select" -f $ch) "$st" "FAIL"
            continue
        }
        $rev = Read-ByteVal $adapter $addr 0x98
        if ($null -eq $rev) {
            Add-Row $devLabel "-" "-" "PROBE" "PMBUS_REVISION ACK" "NACK" "FAIL"
            continue
        }

        # identity: PMBUS_REVISION always; MFR_MODEL block read only when the
        # target names it (the LTM4673 NACKs the block read and latches CML).
        if ($null -ne $dev.pmbus_revision) {
            $revExp = [int](ConvertTo-Byte ([string]$dev.pmbus_revision))
            Add-Row $devLabel "-" "-" "PMBUS_REVISION" ("0x{0:X2}" -f $revExp) ("0x{0:X2}" -f $rev) $(if ($rev -eq $revExp) { "PASS" } else { "FAIL" })
        }
        if ($null -ne $dev.mfr_model) {
            $wantModel = [string]$dev.mfr_model
            $model = ""
            $blk = $adapter.Read_Block([byte]$addr, [byte]0x9A)
            if ($blk.Success -and $null -ne $blk.Bytes) { $model = [Text.Encoding]::ASCII.GetString($blk.Bytes).Trim([char]0) }
            if ($model -eq "") {
                Add-Row $devLabel "-" "-" "MFR_MODEL" $wantModel "(unreadable)" "WARN"
            } elseif ($model -eq $wantModel) {
                Add-Row $devLabel "-" "-" "MFR_MODEL" $wantModel $model "PASS"
            } else {
                Add-Row $devLabel "-" "-" "MFR_MODEL" $wantModel $model "FAIL"
            }
        }
        # clear latched status before the verify pass (program mode only)
        if (-not ($DryRun -or $VerifyOnly)) {
            [void](Send-PmbusByte $adapter $addr 0x03)
            Start-Sleep -Milliseconds 30
        }

        $devWrote = $false
        foreach ($pg in @($dev.pages)) {
            $page = [int]$pg.page
            $rail = [string]$pg.rail
            $prog = [bool]$pg.program
            $vTarget = [double]$pg.vout
            $opTarget = $null
            if ($null -ne $pg.operation) { $opTarget = [int](ConvertTo-Byte ([string]$pg.operation)) }
            $startIdx = $script:Rows.Count

            if (-not (Write-ByteVal $adapter $addr 0x00 $page)) {
                Add-Row $devLabel "$page" $rail "PAGE" ("write PAGE={0}" -f $page) "NACK" "FAIL"
                $script:Summary.Add(("{0}  pg{1}  {2,-18} : FAIL (PAGE select)" -f $devLabel, $page, $rail))
                continue
            }

            $expMant = ConvertTo-Mantissa $vTarget $vmExp
            $expCmdStr = ("0x{0:X4} ({1:N4} V)" -f $expMant, $vTarget)

            $curMode = Read-ByteVal $adapter $addr 0x20
            $curCmd = Read-WordVal $adapter $addr 0x21
            $curOp = Read-ByteVal $adapter $addr 0x01

            # ---- program (skipped in DryRun / VerifyOnly) -------------------
            if (-not ($DryRun -or $VerifyOnly)) {
                if ($prog) {
                    if ($Force -or ($null -eq $curCmd) -or ($curCmd -ne $expMant)) {
                        if (-not (Wait-Ready $adapter $addr $kind $TimeoutMs)) {
                            Write-Log ("  MFR_COMMON not ready within {0} ms before VOUT_COMMAND write" -f $TimeoutMs) "Yellow"
                        }
                        $ok = Write-WordVal $adapter $addr 0x21 $expMant
                        if ($ok) { $devWrote = $true; $script:Wrote = $true }
                        $curStr = "read failed"
                        if ($null -ne $curCmd) { $curStr = ("0x{0:X4}" -f $curCmd) }
                        Add-Row $devLabel "$page" $rail "WRITE VOUT_COMMAND" $expCmdStr ("{0} -> 0x{1:X4}" -f $curStr, $expMant) $(if ($ok) { "PASS" } else { "FAIL" })
                        if (-not $ok) { Write-Log "  VOUT_COMMAND write NACKed" "Red" }
                    } else {
                        Write-Log ("  {0} pg{1} {2}: VOUT_COMMAND already 0x{3:X4} (target 0x{4:X4}) - not rewritten" -f $devLabel, $page, $rail, $curCmd, $expMant) "DarkGray"
                    }
                    if ($null -ne $opTarget -and ($Force -or ($curOp -ne $opTarget))) {
                        if (-not (Wait-Ready $adapter $addr $kind $TimeoutMs)) {
                            Write-Log ("  MFR_COMMON not ready within {0} ms before OPERATION write" -f $TimeoutMs) "Yellow"
                        }
                        $ok = Write-ByteVal $adapter $addr 0x01 $opTarget
                        if ($ok) { $devWrote = $true; $script:Wrote = $true }
                        $curStr = "read failed"
                        if ($null -ne $curOp) { $curStr = ("0x{0:X2}" -f $curOp) }
                        Add-Row $devLabel "$page" $rail "WRITE OPERATION" ("0x{0:X2}" -f $opTarget) ("{0} -> 0x{1:X2}" -f $curStr, $opTarget) $(if ($ok) { "PASS" } else { "FAIL" })
                    }
                }
            } else {
                # plan lines for DryRun / VerifyOnly
                if ($prog) {
                    $curStr = "read failed"
                    if ($null -ne $curCmd) { $curStr = ("0x{0:X4}" -f $curCmd) }
                    $plan = "already matches"
                    if ($null -eq $curCmd -or $curCmd -ne $expMant) { $plan = "WOULD WRITE" }
                    Add-Row $devLabel "$page" $rail "PLAN VOUT_COMMAND" $expCmdStr ("{0} ({1})" -f $curStr, $plan) "INFO"
                    if ($null -ne $opTarget) {
                        $curOpStr = "read failed"
                        if ($null -ne $curOp) { $curOpStr = ("0x{0:X2}" -f $curOp) }
                        $planOp = "already matches"
                        if ($null -eq $curOp -or $curOp -ne $opTarget) { $planOp = "WOULD WRITE" }
                        Add-Row $devLabel "$page" $rail "PLAN OPERATION" ("0x{0:X2}" -f $opTarget) ("{0} ({1})" -f $curOpStr, $planOp) "INFO"
                    }
                }
            }

            # ---- verify ------------------------------------------------------
            # let a VOUT transition finish before measuring
            if (-not ($DryRun -or $VerifyOnly)) {
                [void](Wait-Ready $adapter $addr $kind $TimeoutMs)
                Start-Sleep -Milliseconds 20
            }
            [void](Write-ByteVal $adapter $addr 0x00 $page)
            $vMode = Read-ByteVal $adapter $addr 0x20
            $vCmd = Read-WordVal $adapter $addr 0x21
            $vRo = Read-WordVal $adapter $addr 0x8B
            $vOp = Read-ByteVal $adapter $addr 0x01
            $vTon = Read-WordVal $adapter $addr 0x62
            $vOv = Read-WordVal $adapter $addr 0x40
            $vUv = Read-WordVal $adapter $addr 0x44
            $vSw = Read-WordVal $adapter $addr 0x79
            $vSb = Read-ByteVal $adapter $addr 0x78

            # VOUT_MODE
            $expRead = $vmExp
            if ($null -eq $vMode) {
                Add-Row $devLabel "$page" $rail "VOUT_MODE" ("0x{0:X2}" -f $vmMode) "read failed" "FAIL"
            } else {
                $expRead = Get-VoutExponent $vMode
                Add-Row $devLabel "$page" $rail "VOUT_MODE" ("0x{0:X2}" -f $vmMode) ("0x{0:X2} (2^{1} V/LSB)" -f $vMode, $expRead) $(if ($vMode -eq $vmMode) { "PASS" } else { "FAIL" })
            }

            if ($prog) {
                # VOUT_COMMAND read-back == target mantissa
                if ($null -eq $vCmd) {
                    Add-Row $devLabel "$page" $rail "VOUT_COMMAND" $expCmdStr "read failed" "FAIL"
                } else {
                    $vCmdVolt = $vCmd * [Math]::Pow(2.0, $expRead)
                    Add-Row $devLabel "$page" $rail "VOUT_COMMAND" $expCmdStr ("0x{0:X4} ({1:N4} V)" -f $vCmd, $vCmdVolt) $(if ($vCmd -eq $expMant) { "PASS" } else { "FAIL" })
                }

                # READ_VOUT within tolerance
                if ($null -eq $vRo) {
                    Add-Row $devLabel "$page" $rail "READ_VOUT" ("{0:N4} V +/-{1}%" -f $vTarget, $tolPct) "read failed" "FAIL"
                } else {
                    $vRead = $vRo * [Math]::Pow(2.0, $expRead)
                    $pct = 0.0
                    if ($vTarget -ne 0) { $pct = (($vRead - $vTarget) / $vTarget) * 100.0 }
                    $ok = ([Math]::Abs($pct) -le $tolPct)
                    Add-Row $devLabel "$page" $rail "READ_VOUT" ("{0:N4} V +/-{1}%" -f $vTarget, $tolPct) ("{0:N4} V ({1:+0.00;-0.00}%)" -f $vRead, $pct) $(if ($ok) { "PASS" } else { "FAIL" })
                }

                # OV / UV fault window must bracket the target
                if ($null -ne $vOv -and $null -ne $vUv) {
                    $ovV = $vOv * [Math]::Pow(2.0, $expRead)
                    $uvV = $vUv * [Math]::Pow(2.0, $expRead)
                    $ok = (($uvV -lt $vTarget) -and ($ovV -gt $vTarget))
                    Add-Row $devLabel "$page" $rail "OV/UV WINDOW" ("UV < {0:N4} V < OV" -f $vTarget) ("UV={0:N4} V OV={1:N4} V" -f $uvV, $ovV) $(if ($ok) { "PASS" } else { "FAIL" })
                } else {
                    Add-Row $devLabel "$page" $rail "OV/UV WINDOW" ("UV < {0:N4} V < OV" -f $vTarget) "read failed" "WARN"
                }
            }

            # OPERATION
            if ($null -ne $opTarget) {
                $opName = "OFF"
                if (($opTarget -band 0x80) -ne 0) { $opName = "ON" }
                if ($null -eq $vOp) {
                    Add-Row $devLabel "$page" $rail "OPERATION" ("0x{0:X2} ({1})" -f $opTarget, $opName) "read failed" "FAIL"
                } else {
                    Add-Row $devLabel "$page" $rail "OPERATION" ("0x{0:X2} ({1})" -f $opTarget, $opName) ("0x{0:X2}" -f $vOp) $(if ($vOp -eq $opTarget) { "PASS" } else { "FAIL" })
                }
            }

            # TON_MAX_FAULT_LIMIT (0x62, LINEAR11 ms): program/verify if configured, else report
            $tonTarget = $dev.ton_max_ms
            if ($null -ne $tonTarget) {
                $tonExpWord = ConvertTo-Linear11 ([double]$tonTarget)
                if ($null -eq $vTon) {
                    Add-Row $devLabel "$page" $rail "TON_MAX(0x62)" ("{0:N3} ms (0x{1:X4})" -f [double]$tonTarget, $tonExpWord) "read failed" "FAIL"
                } else {
                    $tonVal = ConvertFrom-Linear11 $vTon
                    $ok = ([Math]::Abs($tonVal - [double]$tonTarget) -le (0.005 * [double]$tonTarget))
                    Add-Row $devLabel "$page" $rail "TON_MAX(0x62)" ("{0:N3} ms (0x{1:X4})" -f [double]$tonTarget, $tonExpWord) ("{0:N3} ms (0x{1:X4})" -f $tonVal, $vTon) $(if ($ok) { "PASS" } else { "FAIL" })
                }
            } else {
                $defMs = $dev.ton_max_default_ms
                if ($null -eq $vTon) {
                    Add-Row $devLabel "$page" $rail "TON_MAX(0x62)" "report only" "read failed" "WARN"
                } else {
                    $tonVal = ConvertFrom-Linear11 $vTon
                    $note = "report only"
                    if ($null -ne $defMs) {
                        if ([Math]::Abs($tonVal - [double]$defMs) -le (0.01 * [double]$defMs)) { $note = "datasheet default {0:N1} ms" -f [double]$defMs }
                        else { $note = "differs from default {0:N1} ms" -f [double]$defMs }
                    }
                    Add-Row $devLabel "$page" $rail "TON_MAX(0x62)" $note ("{0:N3} ms (0x{1:X4})" -f $tonVal, $vTon) "INFO"
                }
            }

            # STATUS: OFF bit on a rail that must be ON is a FAIL, fault bits are a WARN
            $wantOn = ($null -ne $opTarget -and (($opTarget -band 0x80) -ne 0))
            if ($null -eq $vSb) {
                Add-Row $devLabel "$page" $rail "STATUS" "readable" "read failed" "WARN"
            } else {
                $swStr = "STATUS_BYTE=0x{0:X2}" -f $vSb
                if ($null -ne $vSw) { $swStr += (" STATUS_WORD=0x{0:X4}" -f $vSw) }
                if ($wantOn) {
                    if (($vSb -band 0x40) -ne 0) {
                        Add-Row $devLabel "$page" $rail "STATUS" "rail ON (OFF bit clear)" $swStr "FAIL"
                    } elseif (($vSb -band 0x3E) -ne 0) {
                        # bits 5..1: VOUT_OV, IOUT_OC, VIN_UV (LTM4673), TEMP, CML.
                        # bit7 BUSY is not a fault; bit0 is NONE-OF-THE-ABOVE / high-byte flag.
                        Add-Row $devLabel "$page" $rail "STATUS" "no fault bits" $swStr "WARN"
                    } else {
                        Add-Row $devLabel "$page" $rail "STATUS" "rail ON, no fault bits" $swStr "PASS"
                    }
                } else {
                    Add-Row $devLabel "$page" $rail "STATUS" "rail OFF by design (report)" $swStr "INFO"
                }
            }

            $pv = Get-PageVerdict $startIdx
            $script:Summary.Add(("{0}  pg{1}  {2,-18} : {3}" -f $devLabel, $page, $rail, $pv))
        }

        # ---- STORE_USER_ALL ------------------------------------------------
        if (-not ($DryRun -or $VerifyOnly) -and -not $NoStore) {
            if ($devWrote -or $Force) {
                if (-not (Wait-Ready $adapter $addr $kind $TimeoutMs)) {
                    Write-Log ("  MFR_COMMON not ready within {0} ms before STORE_USER_ALL" -f $TimeoutMs) "Yellow"
                }
                $swStore = [Diagnostics.Stopwatch]::StartNew()
                $ok = Send-PmbusByte $adapter $addr 0x15
                if (-not $ok) {
                    Add-Row $devLabel "-" "-" "STORE_USER_ALL" "0x15 accepted" "NACK" "FAIL"
                } else {
                    # LTM4681: 440..4100 ms; LTM4673: tMASS_WRITE (device NACKs everything but MFR_COMMON meanwhile)
                    $ready = Wait-Ready $adapter $addr $kind 10000
                    $ms = $swStore.ElapsedMilliseconds
                    if ($ready) {
                        Add-Row $devLabel "-" "-" "STORE_USER_ALL" "0x15 accepted, busy cleared" ("{0} ms" -f $ms) "PASS"
                    } else {
                        Add-Row $devLabel "-" "-" "STORE_USER_ALL" "0x15 accepted, busy cleared" ("still busy after {0} ms" -f $ms) "FAIL"
                    }
                }
            } else {
                Write-Log ("  {0}: nothing differed from the target - STORE_USER_ALL skipped (use -Force to store anyway)" -f $devLabel) "DarkGray"
            }
        } elseif ($NoStore -and -not ($DryRun -or $VerifyOnly) -and $devWrote) {
            Write-Log ("  {0}: -NoStore set - changes are volatile and will be lost on power cycle" -f $devLabel) "Yellow"
        }

        # ---- optional: RESTORE_USER_ALL to prove NVM content -----------------
        if ($VerifyNvm -and -not ($DryRun -or $VerifyOnly)) {
            [void](Wait-Ready $adapter $addr $kind $TimeoutMs)
            $ok = Send-PmbusByte $adapter $addr 0x16
            if (-not $ok) {
                Add-Row $devLabel "-" "-" "RESTORE_USER_ALL" "0x16 accepted" "NACK" "FAIL"
            } else {
                $ready = Wait-Ready $adapter $addr $kind 5000
                Start-Sleep -Milliseconds 300
                Add-Row $devLabel "-" "-" "RESTORE_USER_ALL" "0x16 accepted, NVM reloaded" ("ready={0}" -f $ready) $(if ($ready) { "PASS" } else { "FAIL" })
            }
        }
    }

    # ---------------- optional second verify after RESTORE ------------------
    if ($VerifyNvm -and -not ($DryRun -or $VerifyOnly)) {
        Write-Log "" "Gray"
        Write-Log "=== NVM read-back after RESTORE_USER_ALL (VOUT_COMMAND / OPERATION must equal target) ===" "Cyan"
        foreach ($dev in @($cfg.devices)) {
            $addr = [int](ConvertTo-Byte ([string]$dev.address))
            $devLabel = "0x{0:X2}" -f $addr
            $vmMode = [int](ConvertTo-Byte ([string]$dev.vout_mode))
            $vmExp = Get-VoutExponent $vmMode
            if (-not (Is-Success (Select-Mux $adapter ([int]$dev.mux_channel)))) { continue }
            if ($null -eq (Read-ByteVal $adapter $addr 0x98)) { continue }
            foreach ($pg in @($dev.pages)) {
                $page = [int]$pg.page
                $rail = [string]$pg.rail
                if (-not [bool]$pg.program) { continue }
                [void](Write-ByteVal $adapter $addr 0x00 $page)
                $vCmd = Read-WordVal $adapter $addr 0x21
                $vOp = Read-ByteVal $adapter $addr 0x01
                $expMant = ConvertTo-Mantissa ([double]$pg.vout) $vmExp
                $expCmdStr = ("0x{0:X4} ({1:N4} V)" -f $expMant, [double]$pg.vout)
                if ($null -eq $vCmd) {
                    Add-Row $devLabel "$page" $rail "NVM VOUT_COMMAND" $expCmdStr "read failed" "FAIL"
                } else {
                    Add-Row $devLabel "$page" $rail "NVM VOUT_COMMAND" $expCmdStr ("0x{0:X4}" -f $vCmd) $(if ($vCmd -eq $expMant) { "PASS" } else { "FAIL" })
                }
                if ($null -ne $pg.operation) {
                    $opTarget = [int](ConvertTo-Byte ([string]$pg.operation))
                    if ($null -eq $vOp) {
                        Add-Row $devLabel "$page" $rail "NVM OPERATION" ("0x{0:X2}" -f $opTarget) "read failed" "FAIL"
                    } else {
                        Add-Row $devLabel "$page" $rail "NVM OPERATION" ("0x{0:X2}" -f $opTarget) ("0x{0:X2}" -f $vOp) $(if ($vOp -eq $opTarget) { "PASS" } else { "FAIL" })
                    }
                }
            }
        }
    }

    [void](Select-Mux $adapter -1)
}
catch {
    Write-Log ("ERROR: " + $_.Exception.Message) "Red"
    $exitCode = 2
}
finally {
    if ($null -ne $adapter) { try { [void](Select-Mux $adapter -1) } catch { } }

    # ---- summary -----------------------------------------------------------
    if ($script:Summary.Count -gt 0) {
        Write-Log "" "Gray"
        Write-Log "================ SUMMARY ================" "White"
        foreach ($s in $script:Summary) {
            $c = "Green"
            if ($s -match ":\s*FAIL") { $c = "Red" } elseif ($s -match ":\s*WARN") { $c = "Yellow" }
            Write-Log ("  " + $s) $c
        }
    }
    Write-Log ("checks : {0} PASS, {1} WARN, {2} FAIL" -f $script:Pass, $script:Warn, $script:Fail) "White"
    if ($exitCode -eq 2) {
        Write-Log "RESULT : ERROR (setup/bus problem)" "Red"
    } elseif ($script:Fail -gt 0) {
        Write-Log "RESULT : FAIL - configuration does not match the targets" "Red"
        if ($exitCode -eq 0) { $exitCode = 1 }
    } else {
        Write-Log "RESULT : PASS - configuration matches the targets" "Green"
    }

    # ---- files -------------------------------------------------------------
    try {
        if (-not (Test-Path $LogDir)) { New-Item -ItemType Directory -Path $LogDir -Force | Out-Null }
        if ($script:Backup.Count -gt 3) {
            [IO.File]::WriteAllLines($bakFile, $script:Backup)
            Write-Log ("backup : {0}" -f $bakFile) "Gray"
        }
        if ($script:Log.Count -gt 0) {
            [IO.File]::WriteAllLines($logFile, $script:Log)
            Write-Host ("log    : {0}" -f $logFile) -ForegroundColor Gray
        }
    } catch {
        Write-Host ("could not write log files: " + $_.Exception.Message) -ForegroundColor Yellow
    }
}
exit $exitCode
