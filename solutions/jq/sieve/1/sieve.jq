.limit as $limit
| [range(2; $limit + 1)] as $numbers
| reduce $numbers[] as $i (
  $numbers;
  if $i then
    [range($i*2; $limit+1; $i)] as $range                         
    | map(if . | IN($range[]) then null end)
  end
)    
| map(select(.))