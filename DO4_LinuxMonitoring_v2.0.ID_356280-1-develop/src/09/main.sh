#!/bin/bash

source ./metrics.sh

if [[ $# -ne 0 ]]; then
  echo "Script works without parametrs"
  exit 1
fi

Metr_folder="/var/www/metrics/index.html"


while true
do
  text > "$Metr_folder"
  nginx -s reload
  sleep 3
done


