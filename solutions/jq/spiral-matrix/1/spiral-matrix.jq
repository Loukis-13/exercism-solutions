.size as $n
| [range($n*$n)+1]
| reduce .[] as $i (
  {
    x: 0,
    y: 0,
    dir_x: 1,
    dir_y: 0,
    step: 0,
    matrix: [range($n) | [range($n) | null]]
  };
  if .x < $n then .matrix[.y][.x] |= $i end
  | if .dir_x == 1 and .x + .dir_x >= $n - .step then
    (.dir_x = 0) | (.dir_y = 1)
  elif .dir_y == 1 and .y + .dir_y >= $n - .step then
    (.dir_x = -1) | (.dir_y = 0)
  elif .dir_x == -1 and .x + .dir_x < 0 + .step then
    (.dir_x = 0) | (.dir_y = -1) | (.step += 1)
  elif .dir_y == -1 and .y + .dir_y < 0 + .step then
    (.dir_x = 1) | (.dir_y = 0)
  end
  | (.x += .dir_x)
  | (.y += .dir_y)
)
| .matrix