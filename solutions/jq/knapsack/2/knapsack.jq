.maximumWeight as $maximumWeight
| reduce .items[] as $item (
  [{weight: 0, value: 0}];
  . + reduce .[] as $acc (
    [];
    . + [$acc | .weight += $item.weight | .value += $item.value]
  )
)
| map(select(.weight <= $maximumWeight).value)
| max
