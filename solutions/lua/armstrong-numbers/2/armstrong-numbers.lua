local ArmstrongNumbers = {}

function ArmstrongNumbers.is_armstrong_number(number)
  local str = tostring(number)
  local n = #str
  local x = 0
  
  for i=1, n do
    x = x + tonumber(str:sub(i, i))^n
  end

  return number == x
end

return ArmstrongNumbers
