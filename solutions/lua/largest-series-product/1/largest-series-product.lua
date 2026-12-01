return function(config)
  digits = config.digits
  span = config.span

  if span < 1 then
    error("span must be greater than 0")
  end
  if span > #digits then
    error("span is too large")
  end
  if not tonumber(digits) then
    error("digits must be a number")
  end
  
  greatest = 0

  span = span - 1
  for i=1, #digits - span do
    part = digits:sub(i, i+span)

    product = 1
    for c in part:gmatch"." do
      product = product * tonumber(c)
    end

    greatest = math.max(greatest, product)
  end

  return greatest
end
