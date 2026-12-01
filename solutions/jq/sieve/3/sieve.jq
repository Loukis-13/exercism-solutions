(.limit + 1) as $limit
| reduce range(2; $limit) as $n (
  [range(2; $limit)];
  if contains([$n]) then . - [range($n*2; $limit; $n)] end
)