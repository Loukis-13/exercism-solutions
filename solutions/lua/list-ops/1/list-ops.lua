local function reduce(xs, value, f)
  for i = 1, #xs do
    value = f(xs[i], value)
  end

  return value
end

local function map(xs, f)
  local result = {}
  
  for i = 1, #xs do
    result[i] = f(xs[i])
  end

  return result
end

local function filter(xs, pred)
  local result = {}
  
  for i = 1, #xs do
    if pred(xs[i]) then
      table.insert(result, xs[i])
    end
  end

  return result
end

return { map = map, reduce = reduce, filter = filter }
