.series as $series |
.sliceLength as $len |
if $series == "" then
  "series cannot be empty" | halt_error
elif ($series | length) < $len then
  "slice length cannot be greater than series length" | halt_error
elif $len == 0 then
  "slice length cannot be zero" | halt_error
elif $len < 0 then
  "slice length cannot be negative" | halt_error
end |
[range($series | length - $len + 1)] |
map($series[. : (. + $len)])
