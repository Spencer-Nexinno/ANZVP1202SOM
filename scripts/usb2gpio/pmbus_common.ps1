# ============================================================================
# pmbus_common.ps1 - shared helpers for capture_golden.ps1 / program_som.ps1
#
# Dot-source AFTER the 32-bit relaunch and after Add-Type of TIDP.SAA.dll
# (Connect-Adapter does the Add-Type).  No side effects at load time.
#
# Adapter: TI USB-TO-GPIO2 (USB2GPIOv2, TIDP.SAA.dll, 32-bit only).
#   - pull-ups: default OpenDrain (board has its own 4.99k).  Enabling the
#     adapter's 2.2k pull-ups makes every ANZVP1202SOM regulator NACK.
#   - SOM mux TCA9546 @0x70: control register needs a raw write [0xE0, value];
#     the adapter's Send_Byte() does not land the byte in the control register.
#       value 0x02 -> ch1 (LTM4681 0x41/0x4F), 0x04 -> ch2 (LTM4673 0x5C)
# ============================================================================

$script:FUSION_BIN = "C:\Program Files (x86)\Texas Instruments\Fusion Digital Power Designer\bin"
$script:MUX_SOM = 0x70

# SOM PMBus topology (Docs/I2C_BUS.xlsx, SOM schematic p.35/36/38).
# The LTM4681 is one 4-phase part with two rail addresses:
#   0x41 (ASEL_01) -> channels 0/1 = PAGE 0/1
#   0x4F (ASEL_23) -> channels 2/3 = PAGE 0/1
# all four VOUTs are tied to VCCINT (0.8V/100A), so all four pages are part
# of the golden configuration.
$script:SOM_DEVICES = @(
    [pscustomobject]@{ Kind = "LTM4673"; Address = 0x5C; MuxChannel = 2; Pages = @(0, 1, 2, 3); File = "ANZVP1202SOM_LTM4673_0x5C.json" }
    [pscustomobject]@{ Kind = "LTM4681"; Address = 0x41; MuxChannel = 1; Pages = @(0, 1);       File = "ANZVP1202SOM_LTM4681_0x41.json" }
    [pscustomobject]@{ Kind = "LTM4681"; Address = 0x4F; MuxChannel = 1; Pages = @(0, 1);       File = "ANZVP1202SOM_LTM4681_0x4F.json" }
)

function ConvertTo-Byte([string]$s) {
    $t = $s.Trim()
    if ($t -match '^0[xX]') { $t = $t.Substring(2) }
    return [byte][Convert]::ToInt32($t, 16)
}

function ConvertTo-HexVal([string]$s) {
    $t = $s.Trim()
    if ($t -match '^0[xX]') { $t = $t.Substring(2) }
    return [Convert]::ToInt32($t, 16)
}

function Format-RegValue([int]$val, [int]$width) {
    if ($width -eq 1) { return ("0x{0:X2}" -f ($val -band 0xFF)) }
    return ("0x{0:X4}" -f ($val -band 0xFFFF))
}

function Is-Success($st) { return ("$st" -eq "Success") }

function Get-VoutExponent([int]$mode) {
    $exp = $mode -band 0x1F
    if ($exp -ge 16) { $exp -= 32 }
    return $exp
}

function Connect-Adapter([bool]$Pullups) {
    Add-Type -Path (Join-Path $script:FUSION_BIN "TIDP.SAA.dll")
    $n = [TIDP.SAA.SMBusAdapter]::Discover()
    if ($n -lt 1) { throw "No TI USB2GPIO adapter found (is it plugged in?)" }
    $a = [TIDP.SAA.SMBusAdapter]::Adapters[0]
    Write-Host ("adapter : " + $a.ToString() + "  fw=" + $a.Version) -ForegroundColor Gray
    if ($Pullups) {
        $rv = [TIDP.SAA.SMBusAdapter+ResistorValue]::Ohm22k
        $st = $a.Set_Pull_Ups($rv, $rv, $rv)
    } else {
        $rv0 = [TIDP.SAA.SMBusAdapter+ResistorValue]::OpenDrain
        $st = $a.Set_Pull_Ups($rv0, $rv0, $rv0)
    }
    $p = $a.Get_Pull_Ups()
    Write-Host ("pullups : CLK=" + $p.Clock + " DATA=" + $p.Data + " ALERT=" + $p.Alert + " (" + $st + ")") -ForegroundColor Gray
    return $a
}

function Select-Mux($a, [int]$ch) {
    if ($ch -lt 0) { $val = 0x00 } else { $val = (1 -shl $ch) -band 0x0F }
    $bytes = [byte[]]@([byte](($script:MUX_SOM -shl 1) -band 0xFF), [byte]$val)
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

function Set-Page($a, [int]$addr, [int]$page) {
    return (Write-ByteVal $a $addr 0x00 $page)
}

function Read-RegValue($a, [int]$addr, [int]$width, [int]$code) {
    if ($width -eq 1) { return (Read-ByteVal $a $addr $code) }
    return (Read-WordVal $a $addr $code)
}

function Write-RegValue($a, [int]$addr, [int]$width, [int]$code, [int]$val) {
    if ($width -eq 1) { return (Write-ByteVal $a $addr $code $val) }
    return (Write-WordVal $a $addr $code $val)
}

function Wait-Ready($a, [int]$addr, [string]$kind, [int]$timeoutMs) {
    # MFR_COMMON (0xEF): LTM4681 bits 6/5/4 (mask 0x70); LTM4673 bit6 + reserved (mask 0x78)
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

function Get-MfrModel($a, [int]$addr) {
    # MFR_MODEL (0x9A) block read.  LTM4681 answers; the LTM4673 NACKs the block
    # read and latches a CML bit -> callers skip it for LTM4673.
    $blk = $a.Read_Block([byte]$addr, [byte]0x9A)
    if ($blk.Success -and $null -ne $blk.Bytes) {
        return [Text.Encoding]::ASCII.GetString($blk.Bytes).Trim([char]0)
    }
    return ""
}

function Read-DeviceConfig($a, $spec, $regMap, [string]$source) {
    # Read every register in the map for this device (paged per page, unpaged
    # once on the first page) and return a golden-schema ordered dictionary.
    $addr = [int]$spec.Address
    $st = Select-Mux $a ([int]$spec.MuxChannel)
    if (-not (Is-Success $st)) { throw ("mux ch{0} select failed: {1}" -f $spec.MuxChannel, $st) }
    $rev = Read-ByteVal $a $addr 0x98
    if ($null -eq $rev) { throw ("no ACK at 0x{0:X2}" -f $addr) }

    $model = ""
    if ($spec.Kind -eq "LTM4681") { $model = Get-MfrModel $a $addr }

    $kindMap = $regMap.PSObject.Properties[$spec.Kind].Value
    $regs = @($kindMap.registers)

    $out = [ordered]@{
        schema         = "anzvp1202som-pmbus-golden-v1"
        captured       = (Get-Date -Format s)
        source         = $source
        kind           = [string]$spec.Kind
        address        = ("0x{0:X2}" -f $addr)
        mux_channel    = [int]$spec.MuxChannel
        pmbus_revision = ("0x{0:X2}" -f $rev)
        mfr_model      = $model
        pages          = @()
        registers      = @()
    }

    foreach ($pg in @($spec.Pages)) {
        if (-not (Set-Page $a $addr $pg)) { throw ("0x{0:X2}: PAGE {1} select failed" -f $addr, $pg) }
        $vm = Read-ByteVal $a $addr 0x20
        $vmStr = "0x00"
        if ($null -ne $vm) { $vmStr = ("0x{0:X2}" -f $vm) }
        $out.pages += [ordered]@{ page = [int]$pg; vout_mode = $vmStr }

        foreach ($r in $regs) {
            if ((-not [bool]$r.paged) -and ([int]$pg -ne [int]$spec.Pages[0])) { continue }
            $width = [int]$r.width
            $val = Read-RegValue $a $addr $width ([int](ConvertTo-Byte ([string]$r.code)))
            $valStr = $null
            if ($null -ne $val) { $valStr = Format-RegValue $val $width }
            $writable = $true
            $wprop = $r.PSObject.Properties['writable']
            if ($null -ne $wprop) { $writable = [bool]$wprop.Value }
            $out.registers += [ordered]@{
                page    = [int]$pg
                code    = [string]$r.code
                name    = [string]$r.name
                width   = $width
                fmt     = [string]$r.fmt
                units   = [string]$r.units
                paged   = [bool]$r.paged
                program = [bool]$r.program
                writable = $writable
                note    = [string]$r.note
                value   = $valStr
            }
        }
    }
    # clear any status bit latched while scanning (e.g. by an unsupported read)
    [void](Send-PmbusByte $a $addr 0x03)
    return $out
}
