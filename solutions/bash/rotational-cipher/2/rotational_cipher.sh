#!/usr/bin/env bash

ascii_lc=abcdefghijklmnopqrstuvwxyz
ascii_uc=ABCDEFGHIJKLMNOPQRSTUVWXYZ

tr "$ascii_lc$ascii_uc" "${ascii_lc:$2}${ascii_lc:0:$2}${ascii_uc:$2}${ascii_uc:0:$2}" <<< "$1"
