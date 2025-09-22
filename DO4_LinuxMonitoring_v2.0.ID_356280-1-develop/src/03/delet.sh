#!/bin/bash
# delet.sh

source ./check.sh
logfile="../02/info2.log"

deletion() {
  if [[ "$param" == 1 ]]; then
    tot_find=0
    tot_deltd=0
    tot_errs=0
    tot_find_fold=0
    tot_deltd_fold=0
    tot_errs_fold=0
  
    echo "Delete using log file? (Y/N)"
    read answer
    if [[ "$answer" =~ ^[Yy]$ ]]; then
      if [ ! -f "$logfile" ]; then
        echo "Log file not found!"
        exit 1
      fi
      # Читаем файл построчно
      while in_file_str= read -r line; do
        # Ищем строки, содержащие "File: "
        if [[ "$line" == *"File: "* ]]; then
          # Извлекаем путь к файлу (всё после "File: " и до следующей запятой)
          file_path=$(echo "$line" | awk -F 'File: |,' '{print $2}' | xargs)
          ((tot_find++))
          echo "Found file: $file_path"
          # rm -f "$file_path";
          # Проверю существование файла, найденного в логфайле
          if [ -f "$file_path" ]; then
            if rm -f "$file_path"; then
              tot_deltd=$((tot_deltd+1))
              echo "Deleted: $file_path"
            else
              ((tot_errs++))
              echo "Failed to delete: $file_path" >&2
            fi
          else
            echo "File not found: $file_path"
          fi
        fi
        # Тоже самое с директориями
        if [[ "$line" == *"Folder: "* ]]; then
          # Извлекаем путь к директории (всё после "Folder: " и до следующей запятой)
          fold_path=$(echo "$line" | awk -F 'Folder: |,' '{print $2}' | xargs)
          ((tot_find_fold++))
          echo "Found folder: $fold_path"
          # Проверю существование диреткории, найденноё в логфайле
          if [ -d "$fold_path" ]; then
            if rm -d "$fold_path"; then
              ((tot_deltd_fold++))
              echo "Deleted: $fold_path"
            else
              ((tot_errs_fold++))
              echo "Failed to delete: $fold_path" >&2
            fi
          else
            echo "File not found: $fold_path"
          fi
        fi
      done < "$logfile"
      echo "> Complete"
      echo "> Total found in logfile: $tot_find"
      echo "> Total deleted: $tot_deltd"
      echo "> Total errors delete file: $tot_errs"
      echo "> Total files not found: $((tot_find - tot_deltd - tot_errs))"
      echo "---"
      echo "> Total folders found in logfile: $tot_find_fold"
      echo "> Total folders deleted: $tot_deltd_fold"
      echo "> Total errors delete folders: $tot_errs_fold"
      echo "> Total folders not found: $((tot_find_fold - tot_deltd_fold - tot_errs_fold))"
    else
      echo "> Fail - files not found"
      exit 0
    fi

  elif [[ "$param" == 2 ]]; then
    echo "Delete files by creation date and time? (Y/N)"
    read answer
    if [[ "$answer" =~ ^[Yy]$ ]]; then
      echo "Enter start date and time (format: YYYY-MM-DD HH:MM)"
      read -r beginning
      echo "Enter end date and time (format: YYYY-MM-DD HH:MM)"
      read -r end

      delete_dir=$(find / -ignore_readdir_race -type d -newermt "$beginning:00" ! -newermt "$end:59" | grep $(date +"%d%m%y") 2>/dev/null)
      delete_file=$(find / -ignore_readdir_race -type f -newermt "$beginning:00" ! -newermt "$end:59" | grep $(date +"%d%m%y") 2>/dev/null)

      rm -rf $delete_dir
      rm -rf $delete_file
    else
      echo "Fail"
      exit 0
    fi

  elif [[ "$param" == 3 ]]; then
    echo "Delete files by name mask ( chars_YYYY-MM-DD)? (Y/N)"
    read answer
    if [[ "$answer" =~ ^[Yy]$ ]]; then
      echo "Enter name mask"
      read -r mask

      if ! [[ "$mask" =~ ^[a-zA-Z0-9_]+$ ]]; then
        echo "Invalid mask! Only letters, numbers and underscore allowed."
        exit 1
      fi

      find / -type f -name "${mask}*" 2>/dev/null | while read -r file; do
        if [ -e "$file" ]; then
          if rm -rf "$file"; then
            echo "Deleted: $file"
          else
            echo "Failed to delete: $file" >&2
          fi
        fi
      done


      find / -type d -name "${mask}*" 2>/dev/null | while read -r dir; do
        if [ -d "$dir" ]; then
          if rm -rf "$dir"; then
            echo "Deleted directory: $dir"
          else
            echo "Failed to delete directory: $dir" >&2
          fi
        fi
      done
      echo "Deletion completed"
    else
      echo "Fail"
      exit 0
    fi
  fi
}
