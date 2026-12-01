def steps:
  if . < 1 then
    "Only positive integers are allowed" | halt_error
  elif . == 1 then
    0
  else
    if . % 2 == 0 then
      . / 2
    else
      . * 3 + 1
    end
    | 1 + steps
  end;
