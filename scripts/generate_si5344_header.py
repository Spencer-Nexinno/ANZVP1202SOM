#!/usr/bin/env python3
import re
import sys
from pathlib import Path
from typing import List, Union

# The operation records are written out by hand instead of using @dataclass:
# this script is executed by whichever interpreter CMake discovers, and some of
# the bundled toolchain environments ship a partial `dataclasses` module that
# silently produces field-less classes (see the "takes 1 positional argument"
# failure seen when the Vitis application build invokes this generator).


class RegisterWrite:
    __slots__ = ("address", "value")

    def __init__(self, address: int, value: int) -> None:
        self.address = address
        self.value = value

    def __eq__(self, other: object) -> bool:
        if not isinstance(other, RegisterWrite):
            return NotImplemented
        return (self.address, self.value) == (other.address, other.value)

    def __hash__(self) -> int:
        return hash(("RegisterWrite", self.address, self.value))

    def __repr__(self) -> str:
        return f"RegisterWrite(address={self.address}, value={self.value})"


class Delay:
    __slots__ = ("milliseconds",)

    def __init__(self, milliseconds: int) -> None:
        self.milliseconds = milliseconds

    def __eq__(self, other: object) -> bool:
        if not isinstance(other, Delay):
            return NotImplemented
        return self.milliseconds == other.milliseconds

    def __hash__(self) -> int:
        return hash(("Delay", self.milliseconds))

    def __repr__(self) -> str:
        return f"Delay(milliseconds={self.milliseconds})"


Operation = Union[RegisterWrite, Delay]
DELAY_PATTERN = re.compile(r"^#\s*Delay\s+(\d+)\s+msec\b", re.IGNORECASE)
REGISTER_PATTERN = re.compile(
    r"^0x([0-9a-f]{1,4})\s*,\s*0x([0-9a-f]{1,2})$", re.IGNORECASE
)


def parse_register_image(path: Path) -> List[Operation]:
    operations: List[Operation] = []
    header_seen = False

    for line_number, raw_line in enumerate(path.read_text(encoding="utf-8").splitlines(), 1):
        line = raw_line.strip()
        if not line:
            continue
        if line.startswith("#"):
            delay_match = DELAY_PATTERN.match(line)
            if delay_match:
                operations.append(Delay(int(delay_match.group(1))))
            continue
        if line.lower() == "address,data":
            if header_seen:
                raise ValueError(f"{path}:{line_number}: duplicate CSV header")
            header_seen = True
            continue
        if not header_seen:
            raise ValueError(f"{path}:{line_number}: data appeared before Address,Data header")

        match = REGISTER_PATTERN.fullmatch(line)
        if not match:
            raise ValueError(f"{path}:{line_number}: invalid register record: {line}")

        address = int(match.group(1), 16)
        value = int(match.group(2), 16)
        if address > 0xFFFF or value > 0xFF:
            raise ValueError(f"{path}:{line_number}: register address or value is out of range")
        operations.append(RegisterWrite(address, value))

    if not header_seen:
        raise ValueError(f"{path}: missing Address,Data header")
    if not operations or not any(isinstance(op, RegisterWrite) for op in operations):
        raise ValueError(f"{path}: no register writes found")
    if not any(isinstance(op, Delay) for op in operations):
        raise ValueError(f"{path}: no documented delay found")

    return operations


def render_header(operations: List[Operation]) -> str:
    lines = [
        "#ifndef SI5344_REGISTERS_H",
        "#define SI5344_REGISTERS_H",
        "",
        "#include <stddef.h>",
        "#include <stdint.h>",
        "",
        "typedef struct {",
        "    uint16_t address;",
        "    uint8_t value;",
        "    uint16_t delay_ms;",
        "} Si5344Operation;",
        "",
        "static const Si5344Operation SI5344_REGISTER_IMAGE[] = {",
    ]

    for operation in operations:
        if isinstance(operation, Delay):
            lines.append(f"    {{ 0u, 0u, {operation.milliseconds}u }},")
        else:
            lines.append(
                f"    {{ 0x{operation.address:04X}u, 0x{operation.value:02X}u, 0u }},"
            )

    lines.extend(
        [
            "};",
            "",
            "#define SI5344_REGISTER_IMAGE_COUNT \\",
            "    (sizeof(SI5344_REGISTER_IMAGE) / sizeof(SI5344_REGISTER_IMAGE[0]))",
            "",
            "#endif",
        ]
    )
    return "\n".join(lines) + "\n"


def main(argv: List[str]) -> int:
    if len(argv) != 3:
        print("Usage: generate_si5344_header.py REGISTER_IMAGE OUTPUT_HEADER", file=sys.stderr)
        return 2

    source = Path(argv[1])
    output = Path(argv[2])
    try:
        header = render_header(parse_register_image(source))
    except (OSError, ValueError) as error:
        print(error, file=sys.stderr)
        return 1

    output.parent.mkdir(parents=True, exist_ok=True)
    output.write_text(header, encoding="utf-8")
    return 0


if __name__ == "__main__":
    raise SystemExit(main(sys.argv))
