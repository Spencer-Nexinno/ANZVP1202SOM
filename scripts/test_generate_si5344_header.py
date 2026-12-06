import sys
import tempfile
import unittest
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
from generate_si5344_header import Delay, RegisterWrite, parse_register_image, render_header


class RegisterImageParserTests(unittest.TestCase):
    def test_preserves_preamble_delay_and_configuration_order(self):
        image_text = """\
# Start configuration preamble
0x0B24,0xC0
0x0540,0x01
# Delay 300 msec
# Start configuration registers
0x0006,0x00
# Start configuration postamble
0x001C,0x01
"""
        with tempfile.TemporaryDirectory() as directory:
            image = Path(directory) / "image.txt"
            image.write_text("Address,Data\n" + image_text, encoding="utf-8")
            operations = parse_register_image(image)

        self.assertEqual(
            operations,
            [
                RegisterWrite(0x0B24, 0xC0),
                RegisterWrite(0x0540, 0x01),
                Delay(300),
                RegisterWrite(0x0006, 0x00),
                RegisterWrite(0x001C, 0x01),
            ],
        )
        header = render_header(operations)
        self.assertLess(header.index("0x0540u"), header.index("{ 0u, 0u, 300u }"))
        self.assertLess(header.index("{ 0u, 0u, 300u }"), header.index("0x0006u"))

    def test_rejects_malformed_register_record(self):
        with tempfile.TemporaryDirectory() as directory:
            image = Path(directory) / "image.txt"
            image.write_text(
                "Address,Data\n0x0001,0x100\n# Delay 300 msec\n",
                encoding="utf-8",
            )

            with self.assertRaises(ValueError):
                parse_register_image(image)


if __name__ == "__main__":
    unittest.main()
