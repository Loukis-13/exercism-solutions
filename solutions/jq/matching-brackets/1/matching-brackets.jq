{
  ")": "(",
  "]": "[",
  "}": "{"
} as $pairs
| reduce (.value / "")[] as $c (
  [];
  if $c | IN("[", "(", "{") then
    . + [$c]
  elif $c | IN("]", ")", "}") then
    if .[-1] == $pairs[$c] then
      .[:-1]
    else
      false | halt_error(0)
    end
  end
)
| length == 0
