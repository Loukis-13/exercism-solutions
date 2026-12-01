#!/usr/bin/env bash

ascii_lc=abcdefghijklmnopqrstuvwxyzabcdefghijklmnopqrstuvwxyz
ascii_uc=ABCDEFGHIJKLMNOPQRSTUVWXYZABCDEFGHIJKLMNOPQRSTUVWXYZ

tr "${ascii_lc:0:26}${ascii_uc:0:26}" "${ascii_lc:$2:26}${ascii_uc:$2:26}" <<< "$1"
