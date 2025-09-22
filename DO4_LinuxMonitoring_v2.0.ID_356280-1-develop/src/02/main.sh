#!/bin/bash

source ./gen_name.sh
source ./date.sh
my_date=$(date '+%d.%m.%y')
size_files_M=${size_files//[^0-9]/}

start_script

available_mb=$(work_space)
number_of_files=$((available_mb/size_files_M))

find_directories=$(find / -type d -writable 2>/dev/null | grep -v -E '/bin|/sbin|/proc|/dev|/sys' | shuf -n 1)

create_files() {
  local dir=$1
  local num_files=$((RANDOM % $((number_of_files/10))))  # Случайное количество файлов (1-расчетного количества файлов/10)

  for ((i=0; i<num_files; i++)); do
    if ! free_space; then
      return 1
    fi

    local file_name=$(generate_name_file $i)
    local file_path="${dir}/${file_name}"
 
    # Создаем файл заданного размера
    dd if=/dev/zero of="$file_path" bs=1M count=$size_files_M status=none
    local creation_date=$(date '+%Y-%m-%d %H:%M:%S')
    local file_size=$(du -h "$file_path" | cut -f1)
    
    echo "File: $file_path, Date: $creation_date, Size: $file_size" >> info2.log
    # ((created_count++))
  done
}

# Основной цикл создания папок и файлов
while free_space; do
  # Находим случайную директорию для создания папки
  directories=${find_directories}
  if [ ${#directories[@]} -eq 0 ]; then
    echo "No suitable directories found" >> info2.log
    break
  fi
  
  random_dir=${directories[$RANDOM % ${#directories[@]}]}
  
  # Генерируем имя папки
  folder_name=$(generate_name_dir $i)
  full_path="${random_dir}/${folder_name}"
  
  # Создаем папку
  mkdir -p "$full_path"
  echo "Folder: $full_path, Date: $my_date" >> info2.log
  ((created_count++))
  
  # Создаем файлы в папке
  if ! create_files "$full_path"; then
    break
  fi
  
  # Проверяем лимит вложенных папок (до 100)
  if [ $created_count -ge 100 ]; then
    break
  fi
done


echo "Total created: ${created_count} items" >>info2.log
echo "Total created: ${created_count} items"

stop_script
