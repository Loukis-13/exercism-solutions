.limit as $limit
| [range(2; $limit + 1)] as $numbers
| reduce $numbers[] as $i (
  $numbers;
  [range($i*2; $limit+1; $i)] as $range | map(if . | IN($range[]) then null end)
)    
| map(select(.))