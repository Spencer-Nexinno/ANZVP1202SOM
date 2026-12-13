# Host regression test for the over-temperature policy.
#
# This test runs on the design PC - it needs no FPGA, no board and no Vitis
# project. Only apps/board_test/src/thermal_policy.c is exercised (it is the
# hardware-free policy core); the SYSMON/reset glue is validated by the board
# build instead.
#
# The design PC ships the AMD/Xilinx host gcc but no C library development
# headers, so the test is built freestanding (see test_host.c) and does not
# link libc.
#
# This PC also has no `make` on PATH. If `make` is unavailable, build and run
# the test with the equivalent direct invocation:
#
#   CC=/opt/Xilinx/2026.1/tps/lnx64/gcc-9.3.0/bin/gcc
#   F="-ffreestanding -nostdlib -O0 -g -Wall -Wextra -Werror -std=c99 -I../src -I."
#   for f in ../src/thermal_policy.c test_host.c thermal_policy_test.c; do
#     $CC $F -c $f -o $(notdir $f:.c=.o); done
#   $CC $F -o thermal_policy_test thermal_policy.o test_host.o thermal_policy_test.o
#   ./thermal_policy_test        # expect: 32 checks, 0 failures / RESULT: PASS

CC      ?= /opt/Xilinx/2026.1/tps/lnx64/gcc-9.3.0/bin/gcc
SRCDIR  := ../src
BIN     := thermal_policy_test

CFLAGS  := -ffreestanding -nostdlib -O0 -g -Wall -Wextra -Werror -std=c99 \
           -I$(SRCDIR) -I.

OBJS    := thermal_policy_test.o test_host.o thermal_policy.o
# Keep the objects in this directory instead of polluting ../src.
vpath %.c $(SRCDIR)

.PHONY: all run clean

all: $(BIN)

$(BIN): $(OBJS)
	$(CC) $(CFLAGS) -o $@ $(OBJS)

%.o: %.c
	$(CC) $(CFLAGS) -c $< -o $@

run: $(BIN)
	./$(BIN)

clean:
	rm -f $(BIN) $(OBJS)
