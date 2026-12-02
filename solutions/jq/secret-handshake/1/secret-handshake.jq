.number as $n
| [range(5) | $n / pow(2; .) | floor % 2] as $seq
| [
    if $seq[0] == 1 then "wink" else null end,
    if $seq[1] == 1 then "double blink" else null end,
    if $seq[2] == 1 then "close your eyes" else null end,
    if $seq[3] == 1 then "jump" else null end
  ]
| if $seq[4] == 1 then reverse end
| map(select(.))