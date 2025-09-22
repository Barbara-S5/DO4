#!/bin/bash

if [[ $# -ne 0 ]]; then
  echo "Script works without parametrs"
  exit 1
fi

VAR="../04/log"
if [[ ! -d "$VAR" ]]; then
  echo 'Folder or file does not exist'
  exit 1
fi

FILE="${VAR}/*.log"

goaccess -o report.html ${FILE} --log-format=COMBINED
chmod +x report.html
cp report.html /var/www/html/
chown www-data:www-data /var/www/html/report.html
chmod 644 /var/www/html/report.html
xdg-open report.html
