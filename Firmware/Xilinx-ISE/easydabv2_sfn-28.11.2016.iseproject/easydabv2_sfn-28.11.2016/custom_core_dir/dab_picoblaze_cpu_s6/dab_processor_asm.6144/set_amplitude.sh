#!/bin/bash -e

MAIN_CMD="wget --auth-no-challenge -O- -dq -t 1 http://admin:admin@192.168.2.4"

$MAIN_CMD/s_000e55 2>/dev/null | head -c 16 | hexdump -v -e '/1 "%02X "'; echo
