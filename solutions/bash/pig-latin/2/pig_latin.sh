#!/usr/bin/env bash

phrase=()

for i in "$@"; do
    if [[ "$i" =~ ^([aeiou]|xr|yt).*$ ]]; then
        phrase+=("${i}ay")
    elif [[ "$i" =~ ^[^aeiou]*qu.*$ ]]; then
        phrase+=("$(sed -E 's/^([^aeiou]*qu)(.*)$/\2\1ay/' <<< "$i")")
    elif [[ "$i" =~ ^[^aeiou]+y.*$ ]]; then
        phrase+=("$(sed -E 's/^([^aeiou]+)(y.*)$/\2\1ay/' <<< "$i")")
    elif [[ "$i" =~ ^[^aeiou]+.*$ ]]; then
        phrase+=("$(sed -E 's/^([^aeiou]+)(.*)$/\2\1ay/' <<< "$i")")
    fi
done

echo "${phrase[*]}"
