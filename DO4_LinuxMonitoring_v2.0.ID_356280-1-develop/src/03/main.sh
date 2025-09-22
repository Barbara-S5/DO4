#!/bin/bash

source ./delet.sh

echo "До отчистки"
sync
df -h /

deletion

echo "После отчистки"
sync
df -h --output=avail / | tail -n 1
