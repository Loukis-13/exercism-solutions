local grains = {}

function grains.square(n)
  return 2^(n-1)
end

function grains.total()
  local c = 0

  for i = 0, 63 do
    c = c + 2^i
  end
  
  return c
end

return grains
