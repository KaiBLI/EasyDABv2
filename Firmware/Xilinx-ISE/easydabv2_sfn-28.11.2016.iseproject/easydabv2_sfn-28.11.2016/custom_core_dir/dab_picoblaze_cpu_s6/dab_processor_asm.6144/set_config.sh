#!/bin/sh

#MAIN_CMD="wget --auth-no-challenge -O- -dq -t 1 http://admin:admin@192.168.1.2"
MAIN_CMD="wget --auth-no-challenge -O- -dq -t 1 http://admin:admin@192.168.2.4"
#MAIN_CMD="wget --auth-no-challenge -O- -dq -t 1 http://admin:adm1in@192.168.2.11"
#MAIN_CMD="wget --auth-no-challenge -O- -dq -t 1 http://192.168.2.11"

$MAIN_CMD/e_070000
sleep 1
#$MAIN_CMD/_070000 --post-file=b_070000.ok
$MAIN_CMD/_070000 --post-file=b_070000
sleep 1
$MAIN_CMD/r_000000
