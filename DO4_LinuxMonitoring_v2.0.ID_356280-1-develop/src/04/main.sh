#!/bin/bash

source ./check.sh
source ./generate.sh
source ./methodes.sh

mkdir -p log
notes=$((RANDOM % 901 + 100)) 
size=$((RANDOM % 5000 + 200))


for (( d=1; d<=5; d++ )); do
  logfile="log/log$d.log"
  for ((i = 0; i < notes; i++)); do
    gen_log $d >> "$logfile"
  done
  sort -t '[' -k 2 -o "$logfile" "$logfile"
done
