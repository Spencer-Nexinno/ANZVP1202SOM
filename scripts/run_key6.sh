#!/bin/sh
# Run board test key 6 (eMMC) over the USB serial console.
export LD_LIBRARY_PATH="/usr/lib/x86_64-linux-gnu${LD_LIBRARY_PATH:+:$LD_LIBRARY_PATH}"
exec /home/eelab02-cto/.workbuddy/binaries/python/versions/3.13.12/bin/python3 \
  /home/eelab02-cto/FPGA_Proj/ANZVP1202SOM/scripts/run_board_tests.py \
  --port /dev/ttyUSB1 --keys 6 --timeout 240
