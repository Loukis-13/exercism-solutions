. as {$bucketOne, $bucketTwo, $goal, $startBucket}
| if $startBucket == "one" then
  [$bucketOne, 0, 1]
else
  [0, $bucketTwo, 1]
end
| {seen: [], queue: [.]}
| until(
  .queue == [] or (.queue[0] | .[0] == $goal or .[1] == $goal);
  .seen += [.queue[0][:-1]]
  | .seen as $seen
  | .queue = .queue[1:] + (
    .queue[0] as [$b1, $b2, $c]
    | ($c + 1) as $c
    | [
        [$bucketOne, $b2, $c],
        [$b1, $bucketTwo, $c],
        [0, $b2, $c],
        [$b1, 0, $c],
        ($b1+$b2 | [([. - $bucketTwo, 0] | max), ([., $bucketTwo] | min), $c]),
        ($b1+$b2 | [([., $bucketOne] | min), ([. - $bucketOne, 0] | max), $c])
    ]
    | map(select(
        (.[:-1] | IN($seen[]) | not) and 
        if $startBucket == "one" then
          .[0] == 0 and .[1] == $bucketTwo | not
        else
          .[0] == $bucketOne and .[1] == 0 | not
        end
    ))
  )
)
| .queue
| if length == 0 then "impossible" | halt_error end
| first
| if .[0] == $goal then
  {moves: .[2], goalBucket: "one", otherBucket: .[1]}
else
  {moves: .[2], goalBucket: "two", otherBucket: .[0]}
end
