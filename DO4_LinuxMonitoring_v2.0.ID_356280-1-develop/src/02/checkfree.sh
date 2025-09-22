#!/bin/bash

source ./varable.sh

free_space() {
    local required_space=1024
    local available_space=$(df -BM / | awk 'NR==2 {gsub("M","",$4); print $4}')

    if [[ $available_space -le $required_space ]]; then
        echo "Not enough disk space for new dirs and files" >> info2.log
        return 1
    fi
    return 0
}

work_space() {
    local required_space=1024
    local available_space=$(df -BM / | awk 'NR==2 {gsub("M","",$4); print $4}')
    local available_to_use=$((available_space - required_space))

    if [ $available_to_use -lt 0 ]; then
        echo "-1"
        return 1
    else
        echo "$available_to_use"
    fi
}