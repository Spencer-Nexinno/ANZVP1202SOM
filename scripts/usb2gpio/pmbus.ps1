<#
.SYNOPSIS
  TI USB-TO-GPIO2 (USB2GPIOv2, VID 1CBE PID 0101) helper for the
  ANZVP1202SOM PMBus regulators (LTM4673 @ 0x5C, LTM4681 @ 0x41/0x4F).

.DESCRIPTION
  Uses TI's Fusion SAA adapter API (TIDP.SAA.dll from Fusion Digital Power
  Designer).  The adapter is 32-bit, so the script relaunches itself in
  32-bit Windows PowerShell.

  Board I2C topology (Docs/ANZVP1202SOM-20260811.pdf, Docs/I2C_BUS.xlsx):
    PS_3V3_I2C (carrier J8.1=SCL, J8.2=SDA, J8.3=GND)
      -> SOM  TCA9546 @ 0x70 : ch0 BOARD_I2C0 (TPM 0x2E)
                               ch1 BOARD_I2C1 (LTM4681 0x41, 0x4F)
                               ch2 BOARD_I2C2 (LTM4673 0x5C)
                               ch3 BOARD_I2C3 (Si5344 0x68)
      -> CARRIER TCA9546 @ 0x76 : ch0..2 QSFP, ch3 EEPROM 0x54/0x5C
  All mux channels are OFF after reset, so the mux channel has to be
  selected before any regulator transaction.

  Adapter J2 wiring to carrier J8:
    J2.9  SCL/GPIO1 -> J8.1 PS_3V3_I2C_SCL
    J2.10 SDA/GPIO0 -> J8.2 PS_3V3_I2C_SDA
    J2.6  GND       -> J8.3 GND
    (J2.5 +3.3V is left unconnected: the board is self-powered.)

.EXAMPLES
  pmbus.ps1 scan
  pmbus.ps1 scan -Channel 1
  pmbus.ps1 read  -Addr 0x5C -Reg 0x79 -Len 2
  pmbus.ps1 write -Addr 0x5C -Reg 0x21 -Data 0CCA
  pmbus.ps1 setvout -Addr 0x5C -Page 0 -Data 1.1
  pmbus.ps1 store -Addr 0x5C
  pmbus.ps1 dump  -Addr 0x5C -Out .\ltm4673_backup.txt
#>
param(
    [Parameter(Position = 0)][string]$Action = "help",
    [Parameter(Position = 1)][string]$Addr = "",
    [string]$Reg = "",
    [string]$Data = "",
    [int]$Len = 1,
    [int]$Channel = -1,
    [int]$Page = -1,
    [string]$Out = "",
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
$MUX_CARRIER = 0x76
# candidate PMBus/I2C addresses behind the SOM mux channels
$CANDIDATES = @{
    0 = @(0x2E)                        # TPM on BOARD_I2C0
    1 = @(0x41, 0x4F)                  # LTM4681 VCCINT / other rail
    2 = @(0x5C)                        # LTM4673
    3 = @(0x68)                        # Si5344
}

function ConvertTo-Byte([string]$s) {
    $t = $s.Trim()
    if ($t -match '^0[xX]') { $t = $t.Substring(2) }
    return [byte][Convert]::ToInt32($t, 16)
}
function ConvertTo-HexBytes([string]$s) {
    $t = ($s -replace '0[xX]', '' -replace '[,\s]', '')
    if ($t.Length -eq 0 -or ($t.Length % 2) -ne 0) { throw "bad hex data '$s'" }
    $out = New-Object System.Collections.Generic.List[byte]
    for ($i = 0; $i -lt $t.Length; $i += 2) {
        $out.Add([byte][Convert]::ToInt32($t.Substring($i, 2), 16))
    }
    return $out.ToArray()
}

function Connect-Adapter {
    Add-Type -Path (Join-Path $FUSION_BIN "TIDP.SAA.dll")
    $n = [TIDP.SAA.SMBusAdapter]::Discover()
    if ($n -lt 1) { throw "No TI USB2GPIO adapter found (is it plugged in?)" }
    $a = [TIDP.SAA.SMBusAdapter]::Adapters[0]
    Write-Host ("adapter : " + $a.ToString() + "  fw=" + $a.Version)
    if ($Pullups) {
        # Opt-in: the adapter's 2.2k pull-ups make every ANZVP1202SOM regulator
        # NACK (the board has its own 4.99k pull-ups), so default is OpenDrain.
        $rv = [TIDP.SAA.SMBusAdapter+ResistorValue]::Ohm22k
        $st = $a.Set_Pull_Ups($rv, $rv, $rv)
    } else {
        $rv0 = [TIDP.SAA.SMBusAdapter+ResistorValue]::OpenDrain
        $st = $a.Set_Pull_Ups($rv0, $rv0, $rv0)
    }
    $p = $a.Get_Pull_Ups()
    Write-Host ("pullups : CLK=" + $p.Clock + " DATA=" + $p.Data + " ALERT=" + $p.Alert + " (" + $st + ")")
    return $a
}

function Select-Mux($a, [int]$ch) {
    # TCA9546 control register: bit n = channel n.  A raw write [0xE0, value]
    # is required: the adapter's Send_Byte() does not land the byte in the
    # control register on this board (verified by a 16-value sweep).
    if ($ch -lt 0) { $val = 0x00 } else { $val = (1 -shl $ch) -band 0x0F }
    $bytes = [byte[]]@([byte](($MUX_SOM -shl 1) -band 0xFF), [byte]$val)
    return $a.I2C_Write_Generic($bytes)
}

function Test-Ack($a, [int]$addr) {
    # PMBUS_REVISION read: any ACKed PMBus device answers, a dumb mux does not.
    $b = [byte]0
    $st = $a.Read_Byte([byte]$addr, [byte]0x98, [ref]$b)
    if ($st -eq [TIDP.SAA.SAAStatus]::Success) { return @{ ok = $true; val = $b } }
    return @{ ok = $false; val = 0 }
}

function Show-Device($a, [int]$addr, [string]$prefix) {
    $b = [byte]0
    $st = $a.Read_Byte([byte]$addr, [byte]0x98, [ref]$b)
    if ($st -ne [TIDP.SAA.SAAStatus]::Success) {
        Write-Host ("{0}0x{1:X2}: no response ({2})" -f $prefix, $addr, $st)
        return $false
    }
    $line = "{0}0x{1:X2}: ACK  PMBUS_REVISION=0x{2:X2}" -f $prefix, $addr, $b
    $id = $a.Read_Block([byte]$addr, [byte]0x9A)   # MFR_MODEL
    if ($id.Success) {
        $s = [Text.Encoding]::ASCII.GetString($id.Bytes).Trim([char]0)
        $line += "  MFR_MODEL='" + $s + "'"
    }
    Write-Host $line
    return $true
}

function Do-Scan($a, [int]$onlyChannel) {
    # Mux presence: a write of 0x00 (all channels off) is ACKed by a powered
    # TCA9546.
    $som = $a.Send_Byte([byte]$MUX_SOM, [byte]0x00)
    $car = $a.Send_Byte([byte]$MUX_CARRIER, [byte]0x00)
    Write-Output ("mux 0x70 (SOM)     : " + $(if ($som -eq [TIDP.SAA.SAAStatus]::Success) { "ACK" } else { "$som" }))
    Write-Output ("mux 0x76 (carrier) : " + $(if ($car -eq [TIDP.SAA.SAAStatus]::Success) { "ACK" } else { "$car" }))
    if ($som -ne [TIDP.SAA.SAAStatus]::Success) {
        Write-Output "no SOM mux on the bus -> check board 12V power and adapter wiring (J2.9->J8.1, J2.10->J8.2, J2.6->J8.3)"
        return
    }
    $channels = @(0, 1, 2, 3)
    if ($onlyChannel -ge 0) { $channels = @($onlyChannel) }
    $found = 0
    foreach ($ch in $channels) {
        $st = Select-Mux $a $ch
        Write-Output ("-- SOM mux ch{0} (0x70 <- 0x{1:X2}) : {2}" -f $ch, (1 -shl $ch), $st)
        if ($st -ne [TIDP.SAA.SAAStatus]::Success) { continue }
        foreach ($addr in $CANDIDATES[$ch]) {
            if (Show-Device $a $addr "     ") { $found++ }
        }
    }
    # carrier mux side (QSFP EEPROMs) for completeness
    if ($onlyChannel -lt 0) {
        if ($car -eq [TIDP.SAA.SAAStatus]::Success) {
            [void]$a.Send_Byte([byte]$MUX_CARRIER, [byte]0x08)   # ch3 EEPROM
            if (Show-Device $a 0x54 "     carrier ch3 ") { $found++ }
            [void]$a.Send_Byte([byte]$MUX_CARRIER, [byte]0x00)
        }
    }
    [void](Select-Mux $a -1)
    Write-Output ("devices answering PMBUS_REVISION: {0}" -f $found)
}

function Ensure-Mux($a, [int]$addr) {
    # pick the SOM mux channel that carries this regulator address
    $ch = -1
    foreach ($k in $CANDIDATES.Keys) {
        if ($CANDIDATES[$k] -contains $addr) { $ch = $k; break }
    }
    if ($ch -lt 0) { throw ("address 0x{0:X2} is not in the known SOM map" -f $addr) }
    if ($Channel -ge 0) { $ch = $Channel }
    $st = Select-Mux $a $ch
    if ($st -ne [TIDP.SAA.SAAStatus]::Success) { throw ("mux select ch{0} failed: {1}" -f $ch, $st) }
}

function Read-PmbusWord($a, [int]$addr, [int]$reg) {
    $hi = [byte]0; $lo = [byte]0
    $st = $a.Read_Word([byte]$addr, [byte]$reg, [ref]$hi, [ref]$lo)
    if ($st -ne [TIDP.SAA.SAAStatus]::Success) { return $null }
    return (([int]$hi -shl 8) -bor [int]$lo)
}

function Do-Dump($a, [int]$addr, [string]$outFile) {
    Ensure-Mux $a $addr
    if (-not (Test-Ack $a $addr).ok) { throw ("no ACK at 0x{0:X2}" -f $addr) }
    $pages = 1
    if ($addr -eq 0x5C) { $pages = 4 }
    elseif ($addr -eq 0x41 -or $addr -eq 0x4F) { $pages = 2 }
    # Standard PMBus configuration + key telemetry registers.
    $regs = @(
        0x01, 0x02, 0x10, 0x19, 0x20, 0x21, 0x22, 0x23, 0x24, 0x25, 0x26, 0x27, 0x28,
        0x29, 0x2B, 0x33, 0x35, 0x36, 0x38, 0x39, 0x40, 0x42, 0x43, 0x44, 0x46, 0x47,
        0x4A, 0x4F, 0x51, 0x60, 0x61, 0x62, 0x64, 0x65, 0x78, 0x79, 0x88, 0x8B, 0x8C,
        0x8D, 0x98, 0x9B
    )
    $lines = New-Object System.Collections.Generic.List[string]
    $lines.Add(("ANZVP1202SOM PMBus dump  {0}  addr=0x{1:X2}" -f (Get-Date -Format s), $addr))
    for ($pg = 0; $pg -lt $pages; $pg++) {
        $st = $a.Write_Byte([byte]$addr, [byte]0x00, [byte]$pg)   # PAGE
        if ($st -ne [TIDP.SAA.SAAStatus]::Success) { $lines.Add(("PAGE {0}: FAIL {1}" -f $pg, $st)); continue }
        foreach ($r in $regs) {
            $b = [byte]0
            $stb = $a.Read_Byte([byte]$addr, [byte]$r, [ref]$b)
            if ($stb -eq [TIDP.SAA.SAAStatus]::Success) {
                $w = Read-PmbusWord $a $addr $r
                if ($null -ne $w) {
                    $lines.Add(("PAGE {0} REG 0x{1:X2} byte=0x{2:X2} word=0x{3:X4}" -f $pg, $r, $b, $w))
                } else {
                    $lines.Add(("PAGE {0} REG 0x{1:X2} byte=0x{2:X2}" -f $pg, $r, $b))
                }
            }
        }
    }
    [void](Select-Mux $a -1)
    if ($outFile -ne "") {
        [IO.File]::WriteAllLines($outFile, $lines)
        Write-Output ("wrote {0} lines to {1}" -f $lines.Count, $outFile)
    } else {
        $lines | ForEach-Object { Write-Output $_ }
    }
}

# ============================================================================
$sw = [Diagnostics.Stopwatch]::StartNew()
switch ($Action.ToLower()) {
    "help" {
        Get-Help $PSCommandPath -Detailed
        break
    }
    "scan" {
        $a = Connect-Adapter
        Do-Scan $a $Channel
        break
    }
    "mux" {
        $a = Connect-Adapter
        $st = Select-Mux $a $Channel
        Write-Output ("0x70 <- 0x{0:X2} : {1}" -f $(if ($Channel -lt 0) { 0 } else { 1 -shl $Channel }), $st)
        break
    }
    "probe" {
        if ($Addr -eq "") { throw "probe needs -Addr" }
        $a = Connect-Adapter
        if ($Channel -ge 0) { [void](Select-Mux $a $Channel) }
        [void](Show-Device $a (ConvertTo-Byte $Addr) "  ")
        [void](Select-Mux $a -1)
        break
    }
    "read" {
        if ($Addr -eq "" -or $Reg -eq "") { throw "read needs -Addr and -Reg" }
        $a = Connect-Adapter
        $ad = ConvertTo-Byte $Addr; $rg = ConvertTo-Byte $Reg
        Ensure-Mux $a $ad
        if (-not (Test-Ack $a $ad).ok) { [void](Select-Mux $a -1); throw ("no ACK at 0x{0:X2}" -f $ad) }
        if ($Len -eq 1) {
            $b = [byte]0
            $st = $a.Read_Byte([byte]$ad, [byte]$rg, [ref]$b)
            Write-Output ("0x{0:X2} reg 0x{1:X2} -> 0x{2:X2} ({3})" -f $ad, $rg, $b, $st)
        } elseif ($Len -eq 2) {
            $w = Read-PmbusWord $a $ad $rg
            if ($null -eq $w) { Write-Output ("0x{0:X2} reg 0x{1:X2} -> read failed" -f $ad, $rg) }
            else { Write-Output ("0x{0:X2} reg 0x{1:X2} -> 0x{2:X4}" -f $ad, $rg, $w) }
        } else {
            $blk = $a.Read_Block([byte]$ad, [byte]$rg)
            if ($blk.Success) { Write-Output ("0x{0:X2} reg 0x{1:X2} -> {2} bytes: {3}" -f $ad, $rg, $blk.Length, [BitConverter]::ToString($blk.Bytes)) }
            else { Write-Output ("0x{0:X2} reg 0x{1:X2} -> block read failed ({2})" -f $ad, $rg, $blk.SAA_Status) }
        }
        [void](Select-Mux $a -1)
        break
    }
    "write" {
        if ($Addr -eq "" -or $Reg -eq "" -or $Data -eq "") { throw "write needs -Addr, -Reg and -Data" }
        $a = Connect-Adapter
        $ad = ConvertTo-Byte $Addr; $rg = ConvertTo-Byte $Reg
        $bytes = ConvertTo-HexBytes $Data
        Ensure-Mux $a $ad
        if (-not (Test-Ack $a $ad).ok) { [void](Select-Mux $a -1); throw ("no ACK at 0x{0:X2}" -f $ad) }
        if ($Page -ge 0) {
            # select the PMBus page first (needed by the restore commands written
            # by program_regulators.ps1: pmbus.ps1 write -Addr .. -Page n -Reg .. -Data ..)
            $stp = $a.Write_Byte([byte]$ad, [byte]0x00, [byte]$Page)
            if ($stp -ne [TIDP.SAA.SAAStatus]::Success) { [void](Select-Mux $a -1); throw ("PAGE {0} select failed: {1}" -f $Page, $stp) }
        }
        if ($bytes.Length -eq 1) {
            $st = $a.Write_Byte([byte]$ad, [byte]$rg, [byte]$bytes[0])
        } elseif ($bytes.Length -eq 2) {
            # -Data is the PMBus value (big-endian as written in the datasheet):
            # e.g. VOUT_COMMAND 0x0CCA -> Write_Word(hi=0x0C, lo=0xCA)
            $st = $a.Write_Word([byte]$ad, [byte]$rg, [byte]$bytes[0], [byte]$bytes[1])
        } else {
            $st = $a.Write_Block([byte]$ad, [byte]$rg, $bytes)
        }
        Write-Output ("0x{0:X2} reg 0x{1:X2} <- {2} : {3}" -f $ad, $rg, [BitConverter]::ToString($bytes), $st)
        [void](Select-Mux $a -1)
        break
    }
    "setvout" {
        if ($Addr -eq "" -or $Page -lt 0 -or $Data -eq "") { throw "setvout needs -Addr, -Page and -Data (volts)" }
        $a = Connect-Adapter
        $ad = ConvertTo-Byte $Addr
        $volts = [double]$Data
        Ensure-Mux $a $ad
        if (-not (Test-Ack $a $ad).ok) { [void](Select-Mux $a -1); throw ("no ACK at 0x{0:X2}" -f $ad) }
        $mode = [byte]0
        $st = $a.Read_Byte([byte]$ad, [byte]0x20, [ref]$mode)   # VOUT_MODE
        if ($st -ne [TIDP.SAA.SAAStatus]::Success) { [void](Select-Mux $a -1); throw "VOUT_MODE read failed" }
        $exp = $mode -band 0x1F
        if ($exp -ge 16) { $exp -= 32 }
        $lsb = [Math]::Pow(2.0, $exp)
        $mant = [int][Math]::Round($volts / $lsb)
        $hi = [byte](($mant -shr 8) -band 0xFF)
        $lo = [byte]($mant -band 0xFF)
        [void]$a.Write_Byte([byte]$ad, [byte]0x00, [byte]$Page)   # PAGE
        $old = Read-PmbusWord $a $ad 0x21
        $st = $a.Write_Word([byte]$ad, [byte]0x21, $hi, $lo)
        $new = Read-PmbusWord $a $ad 0x21
        $ro = Read-PmbusWord $a $ad 0x8B
        Write-Output ("0x{0:X2} PAGE {1}: VOUT_MODE=0x{2:X2} (lsb={3}) VOUT_COMMAND 0x{4:X4} -> 0x{5:X4} ({6}) READ_VOUT=0x{7:X4}" -f $ad, $Page, $mode, $lsb, $old, $new, $st, $ro)
        if ($ro -ne $null) {
            $v = ($ro * $lsb)
            Write-Output ("  READ_VOUT = {0:N4} V (target {1} V)" -f $v, $volts)
        }
        [void](Select-Mux $a -1)
        break
    }
    "send" {
        # send-byte command with no data: e.g. CLEAR_FAULTS 0x03, STORE 0x15, RESTORE 0x16
        if ($Addr -eq "" -or $Reg -eq "") { throw "send needs -Addr and -Reg" }
        $a = Connect-Adapter
        $ad = ConvertTo-Byte $Addr; $rg = ConvertTo-Byte $Reg
        Ensure-Mux $a $ad
        if (-not (Test-Ack $a $ad).ok) { [void](Select-Mux $a -1); throw ("no ACK at 0x{0:X2}" -f $ad) }
        $st = $a.Send_Byte([byte]$ad, [byte]$rg)
        Write-Output ("0x{0:X2} send 0x{1:X2} : {2}" -f $ad, $rg, $st)
        [void](Select-Mux $a -1)
        break
    }
    "store" {
        if ($Addr -eq "") { throw "store needs -Addr" }
        $a = Connect-Adapter
        $ad = ConvertTo-Byte $Addr
        Ensure-Mux $a $ad
        if (-not (Test-Ack $a $ad).ok) { [void](Select-Mux $a -1); throw ("no ACK at 0x{0:X2}" -f $ad) }
        $st = $a.Send_Byte([byte]$ad, [byte]0x15)   # STORE_USER_ALL
        Write-Output ("0x{0:X2} STORE_USER_ALL (0x15) : {1}" -f $ad, $st)
        Start-Sleep -Milliseconds 500
        [void](Select-Mux $a -1)
        break
    }
    "dump" {
        if ($Addr -eq "") { throw "dump needs -Addr" }
        $a = Connect-Adapter
        Do-Dump $a (ConvertTo-Byte $Addr) $Out
        break
    }
    default {
        Write-Output "unknown action '$Action' - use: scan | mux | probe | read | write | setvout | send | store | dump"
        exit 2
    }
}
Write-Output ("done in {0:N1} s" -f ($sw.Elapsed.TotalSeconds))
