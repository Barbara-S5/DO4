#!/bin/bash

if [ "$#" -ne 6 ]; then
    echo "Script works with 6 parametrs"
    exit 1
fi

v_path="$1"

if [[ ! -d "$v_path" || "$v_path" == */ ]]; then
    echo "That path does not exist"
    exit 1
fi

tot_folders="$2"

if ! [[ "$tot_folders" =~ ^[0-9]+$ ]]; then
  echo "Parametr schould include only numbers for the number of subfolders"
  exit 1
fi

fold_letters="$3"

if [[ ${#fold_letters} -gt 7 ]] || ! [[ "$fold_letters" =~ ^[a-z]+$ ]]; then
  echo "Parametrs schould be only 7 letters for folder names"
  exit 1
fi

tot_file="$4"

if ! [[ "$tot_file" =~ ^[0-9]+$ ]]; then
  echo "Parametr schould include only numbers of files in each created folder"
  exit 1
fi

file_letters="$5"
name_part=${file_letters%%.*}
last_part=${file_letters##*.}
if [[ ${#name_part} -gt 7 ]] || [[ ${#last_part} -gt 3 ]] || ! [[ "$file_letters" =~ ^[a-z]+\.[a-z]+$ ]]; then
  echo "Parametrs schould include only 7 letters for the file's name, 3 letters for the extension and dot"
  exit 1
fi

size_files="$6"
if ! [[ "$size_files" =~ ^[0-9]+kb$ ]] || [[ ${size_files%kb} -gt 100 ]]; then
  echo "File size schould be not more than 100 kilobytes"
  exit 1
fi


