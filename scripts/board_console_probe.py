#!/usr/bin/env python3
"""Probe the board test menu console on a serial port and print what is there."""
import sys, time, serial

port = sys.argv[1] if len(sys.argv) > 1 else "/dev/ttyUSB1"
wait = float(sys.argv[2]) if len(sys.argv) > 2 else 2.0

ser = serial.Serial(port, 115200, timeout=0.1)
ser.reset_input_buffer()
ser.write(b"\r")
time.sleep(wait)
data = ser.read(8192)
ser.close()
sys.stdout.write(data.decode("utf-8", "replace"))
sys.stdout.write("\n---END---\n")
