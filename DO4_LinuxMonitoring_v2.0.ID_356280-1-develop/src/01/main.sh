#!/bin/bash

source ./creat.sh

touch info.log
my_date=$(date '+%d.%m.%y')
size_files_K=${size_files//[^0-9]/}

echo "=====================================" >>info.log
echo "Strat creating"
for (( i=1; i<=tot_folders; i++ )); do
  free_space
  folder_name=$(generate_name_dir $i)
  mkdir -p "${v_path}/${folder_name}"
  folder_path="${v_path}/$folder_name"
  echo "${folder_path} ${my_date}" >>info.log
  echo "Создалась папка: ${folder_path} ${my_date}"

  for (( j=1; j<=tot_file; j++ )); do
    free_space
    file_name=$(generate_name_file $j)
    full_path="${v_path}/${folder_name}/${file_name}"
    dd if=/dev/zero of="$full_path" bs=1K count=$size_files_K status=none
    echo "${full_path} ${my_date} ${size_files}" >>info.log
    echo "Создался файл: ${full_path} ${my_date} ${size_files}"
  done
done
echo "=====================================" >>info.log
echo "End creating"
