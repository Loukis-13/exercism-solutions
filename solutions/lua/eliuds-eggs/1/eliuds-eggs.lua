local EliudsEggs = {}

function EliudsEggs.egg_count(number)
  local x = 0

  while number > 0 do
    x = x + number % 2
    number = number // 2
  end

  return x
end

return EliudsEggs
