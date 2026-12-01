def search(val; a; b):
  if b < a then "value not in array" | halt_error end
  | ((b - a) / 2 | floor + a) as $index
  | if .[$index] == val then
      $index
    elif .[$index] < val then
      search(val; $index+1; b)
    else
      search(val; a; $index-1)
    end
;

.value as $val
| .array
| search($val; 0; length)
