#!/bin/sh
# Wrapper for board_por.py: use a python with working pyusb + libusb backend,
# and set LD_LIBRARY_PATH so libusb-1.0 is reachable.
export LD_LIBRARY_PATH="/usr/lib/x86_64-linux-gnu:/tmp/usblib${LD_LIBRARY_PATH:+:$LD_LIBRARY_PATH}"
exec /home/eelab02-cto/.workbuddy/binaries/python/versions/3.13.12/bin/python3 \
  /home/eelab02-cto/FPGA_Proj/ANZVP1202SOM/scripts/board_por.py "$@"
