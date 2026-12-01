.lines as $lines
| reduce range($lines | map(length) | max // 0) as $i (
    [];
    . + [$lines | map(split("")[$i] // "£") | join("") | sub("£+$"; "") | gsub("£"; " ")]
  )