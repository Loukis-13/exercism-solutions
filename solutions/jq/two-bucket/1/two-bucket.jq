.bucketOne as $bucketOne
| .bucketTwo as $bucketTwo
| .goal as $goal
| .startBucket as $startBucket
| if $startBucket == "one" then
  [$bucketOne, 0, 1]
else
  [0, $bucketTwo, 1]
end
| {seen: [],
   queue: [.]}
| until(
  .queue == [] or (.queue[0] | .[0] == $goal or .[1] == $goal);
  .seen += [.queue[0][:-1]]
  | .seen as $seen
  | .queue = .queue[1:] + (.queue[0]
    | (.[2] + 1) as $c
    | [
        [$bucketOne, .[1], $c],
        [.[0], $bucketTwo, $c],
        [0, .[1], $c],
        [.[0], 0, $c],
        [([.[1] - ($bucketTwo - .[0]), 0] | max), ([.[0]+.[1], $bucketTwo] | min), $c],
        (.[0]+.[1] | [([., $bucketOne] | min), ([. - $bucketOne, 0] | max), $c])
    ]
    | map(select(
        (.[:-1] | IN($seen[]) | not) and 
        if $startBucket == "one" then
          .[0] == 0 and .[1] == $bucketTwo | not
        else
          .[0] == $bucketOne and .[1] == 0 | not
        end
    )))
)
| .queue
| if length == 0 then "impossible" | halt_error end
| first
| if .[0] == $goal then
  {moves: .[2], goalBucket: "one", otherBucket: .[1]}
else
  {moves: .[2], goalBucket: "two", otherBucket: .[0]}
end