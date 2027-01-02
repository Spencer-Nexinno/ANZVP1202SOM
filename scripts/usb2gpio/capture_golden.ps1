<#
.SYNOPSIS
  Capture the full PMBus configuration of a known-good ANZVP1202SOM
  (LTM4673 @ 0x5C, LTM4681 @ 0x41 / 0x4F) into golden JSON files.

.DESCRIPTION
  Reads every writable, NVM-stored register listed in golden/register_map.json
  (derived from the LTM4673 / LTM4681 datasheet PMBus command summary: R/W,
  NVM=Y, byte/word) for every page of every regulator, and stores the values
  in golden/ANZVP1202SOM_<part>_<addr>.json.  Those files are the input of
  program_som.ps1 for programming a new SOM.

  Address / reserved / write-protect registers are captured too but flagged
  "program": false so they are never written back.

  -Source <text>  free-form label stored in the files (default: board serial
                  read from the FT4232 USB device if present, else "ANZVP1202SOM")

.EXAMPLE
  .\capture_golden.ps1
  .\capture_golden.ps1 -Source "ANZVP1202SOM SN ANZVP1202C006 (golden unit)"
#>
param(
    [string]$GoldenDir = "",
    [string]$Source = "",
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

if ($GoldenDir -eq "") { $GoldenDir = Join-Path $PSScriptRoot "golden" }
if (-not (Test-Path $GoldenDir)) { New-Item -ItemType Directory -Path $GoldenDir -Force | Out-Null }

$mapFile = Join-Path $GoldenDir "register_map.json"
if (-not (Test-Path $mapFile)) { throw "register map not found: $mapFile" }
$regMap = Get-Content -Raw -Encoding UTF8 -Path $mapFile | ConvertFrom-Json

if ($Source -eq "") {
    $Source = "ANZVP1202SOM"
    try {
        $ft = Get-PnpDevice -PresentOnly -ErrorAction SilentlyContinue |
              Where-Object { $_.InstanceId -like "USB\VID_0403&PID_6011\*" -and $_.InstanceId -notmatch "MI_" } |
              Select-Object -First 1
        if ($null -ne $ft) { $Source = "ANZVP1202SOM " + ($ft.InstanceId -split '\\')[-1] }
    } catch { }
}

Write-Host ("ANZVP1202SOM PMBus golden capture   " + (Get-Date -Format s)) -ForegroundColor White
Write-Host ("source  : " + $Source) -ForegroundColor Gray
Write-Host ("out dir : " + $GoldenDir) -ForegroundColor Gray

$exitCode = 0
$adapter = $null
try {
    $adapter = Connect-Adapter ([bool]$Pullups)

    foreach ($spec in $script:SOM_DEVICES) {
        $addr = [int]$spec.Address
        $label = "0x{0:X2}" -f $addr
        Write-Host ""
        Write-Host ("=== {0} {1} (mux ch{2}) ===" -f $spec.Kind, $label, $spec.MuxChannel) -ForegroundColor Cyan
        $cfg = Read-DeviceConfig $adapter $spec $regMap $Source
        $outFile = Join-Path $GoldenDir $spec.File
        $json = $cfg | ConvertTo-Json -Depth 8
        [IO.File]::WriteAllText($outFile, $json, (New-Object System.Text.UTF8Encoding($false)))

        $nReg = @($cfg.registers).Count
        $nProg = @($cfg.registers | Where-Object { $_.program }).Count
        $nulls = @($cfg.registers | Where-Object { $null -eq $_.value })
        Write-Host ("  PMBUS_REVISION={0}  MFR_MODEL='{1}'" -f $cfg.pmbus_revision, $cfg.mfr_model)
        foreach ($p in $cfg.pages) {
            $vm = ConvertTo-Byte ([string]$p.vout_mode)
            $exp = Get-VoutExponent $vm
            $vc = @($cfg.registers | Where-Object { $_.page -eq $p.page -and $_.code -eq "0x21" })[0]
            $op = @($cfg.registers | Where-Object { $_.page -eq $p.page -and $_.code -eq "0x01" })[0]
            $vStr = "?"
            if ($null -ne $vc -and $null -ne $vc.value) {
                $vStr = ("{0:N4} V" -f ((ConvertTo-HexVal ([string]$vc.value)) * [Math]::Pow(2.0, $exp)))
            }
            Write-Host ("  page {0}: VOUT_MODE=0x{1:X2} (2^{2} V/LSB)  VOUT_COMMAND={3} ({4})  OPERATION={5}" -f `
                $p.page, $vm, $exp, $vc.value, $vStr, $op.value)
        }
        Write-Host ("  registers: {0} entries ({1} programmable), read failures: {2}" -f $nReg, $nProg, $nulls.Count)
        if ($nulls.Count -gt 0) {
            foreach ($x in $nulls) { Write-Host ("    READ FAILED: page {0} {1} {2}" -f $x.page, $x.code, $x.name) -ForegroundColor Yellow }
        }
        Write-Host ("  saved: " + $outFile) -ForegroundColor Green
    }
    [void](Select-Mux $adapter -1)
}
catch {
    Write-Host ("ERROR: " + $_.Exception.Message) -ForegroundColor Red
    $exitCode = 2
}
finally {
    if ($null -ne $adapter) { try { [void](Select-Mux $adapter -1) } catch { } }
}
exit $exitCode
