rtrimstr("\n") // ""
| if . == "" then [""] else split("\n") end 
| map(split(""))
| length as $y_n
| (.[0] | length) as $x_n
| reduce range($y_n*$x_n) as $i (
  .;
  . as $map
  | $i%$x_n as $x
  | ($i/$x_n | floor) as $y
  | $map[$y][$x] |= if . == "." then
      reduce ([-1,-1], [-1, 0], [-1, 1], [0, -1], [0, 1], [1,-1], [1, 0], [1, 1]) as $p (
        0;
        if ($y + $p[0] | . < $y_n and . >= 0) and ($x + $p[1] | . < $x_n and . >= 0) and $map[$y+$p[0]][$x+$p[1]] == "*" then
          .+1
        end
      )
      | if . == 0 then "." else tostring end
    end
)
| map(join(""))