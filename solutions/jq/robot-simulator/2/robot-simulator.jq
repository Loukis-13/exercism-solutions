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
    if .direction == "north" then .position.y += 1
    elif .direction == "east" then .position.x += 1
    elif .direction == "south" then .position.y -= 1
    elif .direction == "west" then .position.x -= 1
    end
  end
)