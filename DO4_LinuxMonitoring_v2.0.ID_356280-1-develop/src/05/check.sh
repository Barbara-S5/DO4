#!/bin/bash

DIR="../04/log"

if [[ $# -ne 1  ]]; then
  echo "Script works with one parametr"
  exit 1
fi

if ! [[ $1 =~ ^[1-4]+$ ]]; then
  echo "Parametr schould be number from 1 to 4"
  exit 1
fi

if [[ ! -d "$DIR" ]]; then
  echo "This directory does not exist"
  exit 1
fi
