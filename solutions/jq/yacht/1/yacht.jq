if .category == "ones" then
  .dice | map(select(. == 1)) | length * 1
elif .category == "twos" then
  .dice | map(select(. == 2)) | length * 2
elif .category == "threes" then
  .dice | map(select(. == 3)) | length * 3
elif .category == "fours" then
  .dice | map(select(. == 4)) | length * 4
elif .category == "fives" then
  .dice | map(select(. == 5)) | length * 5
elif .category == "sixes" then
  .dice | map(select(. == 6)) | length * 6
elif .category == "full house" and (.dice | unique | length == 2) then
  .dice
  | sort as $sorted
  | if map(select(. == $sorted[0])) | length | IN(2,3) then
    . | add
  else
    0
  end
elif .category == "four of a kind" then
  .dice
  | sort as $sorted
  | if map(select(. == $sorted[0])) | length >= 4 then
    $sorted[0] * 4
  elif map(select(. == $sorted[4])) | length >= 4 then
    $sorted[4] * 4
  else
    0
  end
elif .category == "little straight" and (.dice | sort) == [1,2,3,4,5] then
  30
elif .category == "big straight" and (.dice | sort) == [2,3,4,5,6] then
  30
elif .category == "choice" then
  .dice | add
elif .category == "yacht" and (.dice | unique | length == 1) then
  50
else
  0
end