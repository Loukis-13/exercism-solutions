if (.strand1 | length) != (.strand2 | length) then
  "strands must be of equal length" | halt_error
end
| [(.strand1 | explode), (.strand2 | explode)]
| transpose
| reduce .[] as [$s1, $s2] (0; . + (if $s1 != $s2 then 1 else 0 end))