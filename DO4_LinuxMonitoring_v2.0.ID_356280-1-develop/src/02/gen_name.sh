#!/bin/bash

source ./checkfree.sh

generate_name_dir(){
  local iteration=$1
  local fol_letters=${fold_letters}
  local min_char=5
  local my_date=$(date '+%d%m%y')
  local length=${#fol_letters}
  local result=""

  counters=()
  for ((i = 0; i < length; i++)); do
    counters[i]=$((1 + iteration))
  done

  for ((i = 1; i < iteration; i++)); do
      for ((j = 0; j < length; j++)); do
          if (( j == 0 || counters[j-1] <= counters[j] )); then
              ((counters[j]++))
              break
          fi
      done
  done


  for ((i = 0; i < length; i++)); do
    for ((k = 0; k < counters[i]; k++)); do
      result+=${fol_letters:i:1}
    done
  done

  while [ ${#result} -lt $min_char ]; do
    result+=${fol_letters:0:1}
  done

  result=$(echo $result | grep -o . | sort | tr -d '\n')
  echo "${result}_${my_date}"

}

generate_name_file(){
  local min_char=4
  local iteration=$1
  local namee=${name_part}
  local expansion=${last_part}
  local length_n=${#namee}
  local length_ex=${#expansion}
  local my_date=$(date '+%d%m%y')
  local res_name=""
  local res_ext=${expansion}

  counters_1=()
  for ((i = 0; i < length_n; i++)); do
    counters_1[i]=$((1 + iteration))
  done

  for ((i = 1; i < iteration; i++)); do
      for ((j = 0; j < length_n; j++)); do
          if (( j == 0 || counters_1[j-1] <= counters_1[j] )); then
              ((counters_1[j]++))
              break
          fi
      done
  done

  for ((i = 0; i < length_n; i++)); do
    for ((k = 0; k < counters_1[i]; k++)); do
      res_name+=${namee:i:1}
    done
  done

  while [ ${#res_name} -lt $min_char ]; do
    res_name+=${namee:0:1}
  done

res_name=$(echo $res_name | grep -o . | sort | tr -d '\n')
echo "${res_name}_${my_date}.${res_ext}"

}

