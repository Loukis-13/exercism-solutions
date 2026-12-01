return function(config)
  digits = config.digits
  span = config.span

  assert(span < 1)
  assert(span > #digits)
  assert(not tonumber(digits))
  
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
