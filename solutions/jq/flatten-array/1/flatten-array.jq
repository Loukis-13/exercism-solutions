def flatten:
  reduce .[] as $i (
    [];
    if $i == null then
      .
    elif ($i | type) == "array" then
      . + ($i | flatten)
    else
      . + [$i]
    end
  )
;

.array | flatten
