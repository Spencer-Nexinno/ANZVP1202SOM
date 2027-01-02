# ANZVP1202SOM Regulator Bring-Up Record (TI USB-TO-GPIO2 / PMBus)

Date: 2027-01-02 (session 18:35 - 20:30 GMT+8)
Author: WorkBuddy AI session log, transcribed by request

This file records everything done in the regulator-programming session on the
ANZVP1202SOM (LTM4673 @ 0x5C, LTM4681 @ 0x41 / 0x4F) using the TI USB-TO-GPIO2
adapter, including the incident that left the LTM4681 partially unreachable.

---

## 1. Goal

1. Set up the TI USB-TO-GPIO2 (USB2GPIOv2) adapter to program the SOM
   regulators over PMBus.
2. Build a program + verify script for the regulators.
3. Capture a golden configuration image from this known-good SOM and build a
   programmer that can program a new SOM from that image, verified by
   re-programming this SOM again.
4. Investigate a regression that appeared after an NVM-verify experiment.

## 2. Hardware setup

- Adapter: TI USB2GPIOv2, VID 1CBE / PID 0101, firmware 2.1.0.0.
  - Windows driver enumerates as COM ports; the control interface is accessed
    through `TIDP.SAA.dll` from Fusion Digital Power Designer 7.12.1
    (`C:\Program Files (x86)\Texas Instruments\Fusion Digital Power Designer\bin`).
  - The DLL is x86-only: every script self-relaunches under 32-bit PowerShell
    (`%WINDIR%\SysWOW64\WindowsPowerShell\v1.0\powershell.exe`).
  - Adapter pull-ups must stay **OpenDrain**; the board has its own 4.99 kOhm.
    Enabling the adapter 2.2 kOhm pull-ups makes every device NACK.
- SOM I2C topology:
  - TCA9546 mux @ 0x70 selects the regulator bus: ch1 = LTM4681 (0x41 / 0x4F),
    ch2 = LTM4673 (0x5C).
  - The mux control register must be written as a raw I2C write
    `I2C_Write_Generic([0xE0, value])` (0x02 -> ch1, 0x04 -> ch2, 0x06 -> both,
    0x00 -> none). The adapter's `Send_Byte` does not decode correctly for it.
  - Global addresses 0x5A / 0x5B always answer (LTM4681, cannot be deactivated).

## 3. Tooling created (`scripts/usb2gpio/`)

| File | Purpose |
| --- | --- |
| `pmbus_common.ps1` | Shared library: adapter connect, mux select, byte/word R/W, PAGE, Wait-Ready (MFR_COMMON 0xEF), golden-schema `Read-DeviceConfig`. |
| `pmbus.ps1` | Interactive helper: scan / mux / probe / read / write / setvout / send / store / dump. |
| `regulator_targets.json` | Declarative target list for the first program+verify script. |
| `program_regulators.ps1` (+ `.cmd`) | First-generation programmer: fixed target list, program + STORE_USER_ALL + verify. 39 PASS / 0 FAIL on 2027-01-02 18:56. |
| `golden/register_map.json` | Register map per part (code, width, format, paged, program, writable flags), derived from the LTM4681 / LTM4673 datasheets; silicon exceptions annotated (see section 5). |
| `capture_golden.ps1` | Captures the golden image: reads every mapped register on all pages of each device into `golden/ANZVP1202SOM_*.json`. |
| `golden/ANZVP1202SOM_LTM4673_0x5C.json` | Golden image, 189 entries (186 programmable), 4 pages: 1.1 V / 1.8 V / 1.5 V / 0.8 V. |
| `golden/ANZVP1202SOM_LTM4681_0x41.json` | Golden image, 99 entries (95 programmable): page 0 = ch0 VCCINT 0.8 V ON (OPERATION 0x80, VOUT_COMMAND 0x0CCD), page 1 = ch1 OFF. |
| `golden/ANZVP1202SOM_LTM4681_0x4F.json` | Golden image for the channels 2/3 controller: both pages OFF, VOUT_COMMAND 0x0CC9. |
| `program_som.ps1` | New-SOM programmer from the golden image: survey -> diff -> backup -> safe sequence (OUTPUT OFF -> write -> OUTPUT ON) -> STORE_USER_ALL -> verify (registers + READ_VOUT +/- 2.5 % + STATUS). Switches: `-VerifyOnly -DryRun -NoStore -VerifyNvm -ForceNvmVerify -Force -KeepOutputs -TimeoutMs -LogDir -Pullups`. Exit 0 PASS / 1 FAIL / 2 bus error. |
| `ltm4673_rw.json`, `ltm4681_rw.json` | Datasheet register-command dumps used as source for `register_map.json`. |

Logs and pre-program backups are written to `results/pmbus/` (git-ignored):
`som_program_<ts>.log`, `backup_<ts>/`.

## 4. Session timeline

| Time | Action | Result |
| --- | --- | --- |
| 18:35-18:50 | Adapter discovery, driver/DLL setup, wiring (J2.9 SCL / J2.10 SDA / J2.6 GND to carrier J8), mux decode debugging. | Bus reachable; mux raw-write fix. |
| 18:56 | First live program (`program_regulators.ps1`): 0x41 VOUT_COMMAND 0x0CC9 -> 0x0CCD + STORE. | 39 PASS / 0 FAIL, exit 0. |
| 19:00-19:13 | Golden capture (all pages, 3 devices) + `program_som.ps1` written; timing fixes for 0x33/0xF5 (need ~150 ms after OUTPUT OFF) and retry logic for 0xF7 (read-only). | `-DryRun` PASS; `-Force` PASS: 376 regs checked, 188 written, 0 FAIL, exit 0. |
| 19:13:53 | `program_som.ps1 -Force -VerifyNvm` (NVM proof experiment). | **Incident** - see section 6. |
| 19:18-20:15 | Golden comparison, recovery attempts (CLEAR_FAULTS, MFR_RESET, page tests, addressing experiments), power cycle. | 0x41 registers match golden; output stays 0 V; 0x4F never returned. |
| 20:17-20:20 | Board powered again; global-address recovery attempts: write `MFR_ADDRESS 0xE6 = 0x4F` via 0x5A, `STORE_USER_ALL` via 0x5B, `MFR_RESET` via 0x5B. | Writes accepted; 0x4F still NACK, and after the global MFR_RESET 0x41 also stopped answering. Die still ACKs global 0x5A/0x5B (rev 0x22) - it is powered but unaddressed. |
| 20:26 | User asked for this record + commit + push. | Waiting for one more 12 V power cycle to see if both rail addresses come back. |

## 5. Silicon findings (measured, not documented in the datasheet text)

- LTM4673: `PMBUS_REVISION` 0x11; `MFR_MODEL` block read NACKs and latches CML
  (0x80) -> identify by revision only. `MFR_COMMON` ready mask 0x78.
- LTM4681: `PMBUS_REVISION` 0x22; `MFR_MODEL` = "LTM4681"; ready mask 0x70.
- LTM4681 is one 4-channel part with two address groups: ASEL_01 -> 0x41
  (ch0/ch1 = PAGE 0/1), ASEL_23 -> 0x4F (ch2/ch3 = PAGE 0/1).
- **PAGE 0x02/0x03 writes on 0x41 are ACKed but ignored** - reads return the
  previous page's data. Never treat them as channel 2/3.
- `FREQUENCY_SWITCH (0x33)` and `MFR_PWM_CONFIG (0xF5)` NACK unless the channel
  has been OFF for roughly 80-100 ms; the script waits 150 ms after OUTPUT OFF
  and retries with CLEAR_FAULTS.
- `MFR_ICHIP_CAL_GAIN (0xF7)` always NACKs on this silicon and latches
  STATUS_CML 0x40 regardless of value; the register keeps 0x03E8 ->
  flagged `writable: false`, verified by readback only.
- READ_VOUT can need ~1 s to settle after OUTPUT ON (verify loop retries).
- Per datasheet p.35/36: the resistor-config (RCONFIG) pins are measured **only
  at power-up reset, after MFR_RESET or after RESTORE_USER_ALL**. With
  `MFR_CONFIG_ALL (0xD1) bit6 = 0` (golden 0x21) the pin straps override the
  stored values on every such event - measured: VOUT_COMMAND always ends up at
  the pin-strap value 0x0CC9 (0.799 V) after any power-up/restore, while
  0x0CCD (0.800 V) only survives in RAM until then. Golden 0xE6 = 0x4F,
  0xFA = 0x80.

## 6. Incident: `-VerifyNvm` broke the LTM4681 access

At 19:13:53 `program_som.ps1 -Force -VerifyNvm` was run as an NVM-proof
experiment. Its `RESTORE_USER_ALL (0x16)` step:

1. Reloaded the LTM4681 from NVM and re-read the resistor-config pins ->
   `VOUT_COMMAND` reverted 0x0CCD -> 0x0CC9 (pin strap), ch0 stopped
   delivering: `OPERATION = 0x80` but `READ_VOUT = 0 V`,
   `STATUS_WORD = 0x0840` (POWER_GOOD# + OFF).
2. The channels 2/3 controller (ASEL_23 -> 0x4F) stopped ACKing and never came
   back - including after a 12 V power cycle.
3. Later attempts to reach ch2/ch3 through PAGE 2/3 on 0x41 were invalid (see
   section 5) and one of them wrote `OPERATION = 0x00` onto ch0 by mistake; it
   was restored to the golden value (`OPERATION 0x80`, `VOUT_COMMAND 0x0CCD`)
   and `-VerifyOnly` then showed 95/95 registers matching golden.
4. Global-address recovery attempts (write 0xE6 = 0x4F via 0x5A, STORE_USER_ALL
   via 0x5B, MFR_RESET via 0x5B) were accepted by the die, but 0x4F stayed
   NACK and the last global MFR_RESET also took 0x41 off the bus. At the time
   of writing only global 0x5A/0x5B answer, which proves the die is powered
   but both rail addresses are unresponsive.

`-VerifyNvm` is now **blocked for the LTM4681** in `program_som.ps1` unless
`-ForceNvmVerify` is passed; the recommended flow is `-Force` without
`-VerifyNvm`.

## 7. Verification status (last `-VerifyOnly`, 19:23:28, after power cycle)

- LTM4673 0x5C: **PASS** - 186/186 registers, rails 1.1002 / 1.8000 / 1.5001 /
  0.7998 V.
- LTM4681 0x41: 95 registers read, 94 match golden; FAIL: `VOUT_COMMAND`
  0x0CC9 vs golden 0x0CCD (pin-strap override, section 5), `READ_VOUT 0.0000 V`
  while golden says the rail is ON.
- LTM4681 0x4F: no ACK -> not verifiable.
- Total: 281 checked, 4 FAIL. After the 20:18 global MFR_RESET even 0x41 went
  NACK (die alive on 0x5A/0x5B only); a fresh 12 V power cycle is the next
  recovery step.

## 8. Open items / recommendations

1. **Recover the LTM4681 addressing** (needs one more VIN power cycle, then
   `-VerifyOnly`). If 0x41/0x4F return, re-run `program_som.ps1 -Force`
   (without `-VerifyNvm`) to re-establish the golden image, then `-VerifyOnly`.
2. **Decide the VOUT_COMMAND policy**: either set `MFR_CONFIG_ALL bit6` in the
   golden (stored config wins over pin straps) or accept the pin-strap value
   0x0CC9 (0.799 V, ~0.1 % low) as the real power-cycled value and update the
   golden accordingly. As long as bit6 = 0, golden 0x0CCD can never survive a
   power-up/restore on this board.
3. ch2/ch3 (0x4F) must be verified/programmed through the 0x4F address only;
   the golden keeps them OFF (OPERATION 0x00).
4. If the addresses do not come back after a clean VIN cycle, the LTM4681
   channel-2/3 controller (and possibly the whole part) needs hardware-level
   investigation (RMA / rework / re-flow), since PMBus cannot address it.

## 9. How to use the tooling

```powershell
# verify this SOM matches the golden image (read-only)
scripts\usb2gpio\program_som.ps1 -VerifyOnly

# program a new SOM from the golden image + STORE + verify
scripts\usb2gpio\program_som.ps1

# full rewrite of every programmable register + STORE + verify
scripts\usb2gpio\program_som.ps1 -Force

# re-capture the golden image from a known-good SOM
scripts\usb2gpio\capture_golden.ps1
```

All scripts auto-relaunch in 32-bit PowerShell for the x86 TI DLL; run them
with the TI adapter connected and the SOM powered.
