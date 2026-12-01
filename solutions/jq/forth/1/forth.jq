def map_replace(str; map):
  reduce (map | to_entries)[] as {$key, $value} (
    str;
    gsub($key; $value)
  );

def get(n):
  if length == 0 then
    "empty stack" | halt_error
  elif n == 2 and length == 1 then
    "only one value on the stack" | halt_error
  else
    .[-n:]
  end;

.instructions
| map(ascii_downcase)
| reduce .[] as $i (
  {};
  if $i | startswith(": ") then
    ($i | capture(": (?<name>\\S+) (?<def>.+) ;")) as {$name, $def}
    | if $name | test("-?\\d+") then "illegal operation" | halt_error end
    | .[$name | sub("(?<c>[+*])"; "\\"+.c)] = map_replace($def; .)
  else
    map_replace($i; .)
  end
)
| reduce (. / " ")[] as $i (
  [];
  if $i == "+" then
    .[:-2] + [get(2) | .[-2] + .[-1]]
  elif $i == "-" then
    .[:-2] + [get(2) | .[-2] - .[-1]]
  elif $i == "*" then
    .[:-2] + [get(2) | .[-2] * .[-1]]
  elif $i == "/" then
    .[:-2] + [get(2)
              | if .[-1] == 0 then "divide by zero" | halt_error end
              | .[-2] / .[-1]
              | floor]
  elif $i == "dup" then
    . + get(1)
  elif $i == "drop" then
    if get(1) then .[:-1] end
  elif $i == "swap" then
    .[:-2] + [get(2) | .[-1], .[-2]]
  elif $i == "over" then
    . + [get(2)[-2]]
  elif $i | test("\\d+") then
    . + [$i | tonumber]
  else
    "undefined operation" | halt_error
  end
)