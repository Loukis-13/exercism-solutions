.maximumWeight as $mw
| reduce .items[] as $item (
  [{weight: 0, value: 0}];
  . + (reduce .[] as $acc (
    [];
    . + [$acc | .weight += $item.weight | .value += $item.value]
  ))
)
| map(select(.weight <= $mw))
| max_by(.value)
| .value
