#!/usr/bin/env bash

if [[ $1 -ge 2 ]]; then
    echo -n 2

    declare -a numbers

    for ((i = 3; i <= $1; i+=2)); do
        [[ ${numbers[$i]} ]] && continue
    
        echo -n " $i"
    
        for ((j = i * 2; j <= $1; j += i)); do
            numbers[$j]=true
        done
    done
fi
