local ArmstrongNumbers = {}

function ArmstrongNumbers.is_armstrong_number(number)
  local _number = number
  local n = math.floor(math.log(number, 10)) + 1
  local x = 0
  
  while _number > 0 do
    x = x + (_number%10)^n
    _number = _number // 10
  end
  
  return number == x
end

return ArmstrongNumbers
