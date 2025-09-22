#!/bin/bash

if [ "$#" -ne 3 ]; then
    echo "Script works with 3 parametrs"
    exit 1
fi

fold_letters="$1"

if [[ ${#fold_letters} -gt 7 ]] || ! [[ "$fold_letters" =~ ^[a-z]+$ ]]; then
  echo "Parametrs schould be only 7 letters for folder names"
  exit 1
fi

file_letters="$2"
name_part=${file_letters%%.*}
last_part=${file_letters##*.}
if [[ ${#name_part} -gt 7 ]] || [[ ${#last_part} -gt 3 ]] || ! [[ "$file_letters" =~ ^[a-z]+\.[a-z]+$ ]]; then
  echo "Parametrs schould include only 7 letters for the file's name, 3 letters for the extension and dot"
  exit 1
fi

size_files="$3"
if ! [[ "$size_files" =~ ^[0-9]+Mb$ ]] || [[ ${size_files%Mb} -gt 100 ]]; then
  echo "File size schould be not more than 100 Megabytes"
  exit 1
fi


