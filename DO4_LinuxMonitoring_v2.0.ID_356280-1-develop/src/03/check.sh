#!/bin/bash

if [ "$#" -ne 1 ]; then
  echo "Scripts works witn 1 Parametrs"
  exit 1
fi

param="$1"
if ! [[ "$param" =~ ^[1-3]+$ ]]; then
  echo "Paramet should be number from 1 to 3"
  exit 1
fi
