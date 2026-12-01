reduce ((.instructions // "") / "")[] as $c (
  .robot;
  if $c == "R" then
    .direction = {
      "north": "east",
      "east": "south",
      "south": "west",
      "west": "north"
    }[.direction]
  elif $c == "L" then
    .direction = {
      "north": "west",
      "east": "north",
      "south": "east",
      "west": "south"
    }[.direction]
  else
    {
      "north": [0, 1],
      "east": [1, 0],
      "south": [0, -1],
      "west": [-1, 0]
    }[.direction] as [$x, $y]
    | .position.x += $x
    | .position.y += $y
  end
)