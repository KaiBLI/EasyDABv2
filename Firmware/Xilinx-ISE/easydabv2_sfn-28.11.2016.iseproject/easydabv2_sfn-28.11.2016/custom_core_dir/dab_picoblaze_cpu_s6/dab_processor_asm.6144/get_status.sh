#!/bin/bash -e

MAIN_CMD="wget --auth-no-challenge -O- -dq -t 1 http://admin:admin@192.168.2.4"

$MAIN_CMD/s_000000 2>/dev/null | head -c 16 | hexdump -v -e '/1 "%02X "'; echo
sleep 0.1
$MAIN_CMD/s_000100 2>/dev/null | head -c 16 | hexdump -v -e '/1 "%02X "'; echo
sleep 0.1
$MAIN_CMD/s_000200 2>/dev/null | head -c 16 | hexdump -v -e '/1 "%02X "'; echo
sleep 0.1
$MAIN_CMD/s_000300 2>/dev/null | head -c 16 | hexdump -v -e '/1 "%02X "'; echo
sleep 0.1
$MAIN_CMD/s_000400 2>/dev/null | head -c 16 | hexdump -v -e '/1 "%02X "'; echo
sleep 0.1
$MAIN_CMD/s_000900 2>/dev/null | head -c 16 | hexdump -v -e '/1 "%02X "'; echo
sleep 0.1
$MAIN_CMD/s_000a00 2>/dev/null | head -c 16 | hexdump -v -e '/1 "%02X "'; echo
sleep 0.1
$MAIN_CMD/s_000e00 2>/dev/null | head -c 16 | hexdump -v -e '/1 "%02X "'; echo
