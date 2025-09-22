 #!/bin/bash

source ./check.sh
cd ${DIR}
FILE="*.log"

if [[ $1 = 1 ]]; then
  awk '{print $0}' ${FILE} | sort -nk 9 ${FILE}
elif [[ $1 = 2 ]]; then
  awk '{print $1}' ${FILE} | sort -u
elif [[ $1 = 3 ]]; then
  awk '$9 ~ /^[45][0-9][0-9]$/' ${FILE}
else
  awk '$9 ~ /^[45][0-9][0-9]$/ {print $1}' ${FILE} | sort -u
fi
