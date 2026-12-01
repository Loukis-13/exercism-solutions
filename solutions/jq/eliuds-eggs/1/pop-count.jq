.number as $number
| ($number | log2 | floor + 1) as $size
| reduce range($size; -1; -1) as $i (
  {$number, bits: 0};
  pow(2; $i) as $pow
  | if $pow <= .number then
    .number -= $pow | .bits += 1
  end
)
| .bits