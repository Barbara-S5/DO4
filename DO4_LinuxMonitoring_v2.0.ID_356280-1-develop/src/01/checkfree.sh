#!/bin/bash

source ./varable.sh

free_space(){
  check=$( df -BG / | awk '{gsub("G","",$4); print $4}' | sed -n '2p' )
  if [[ ${check} -le 1 ]]; then
    echo "Not enough disk space for new dirs and files"
    exit 1

  fi
}



