["eggs", "peanuts", "shellfish", "strawberries", "tomatoes", "chocolate", "pollen", "cats"] as $allergies
| .input.score as $score
| .input.item as $item
| if .property == "allergicTo" then
  $allergies | index($item) | $score / pow(2; .) | floor % 2 | . == 1
else
  [range(8) | select($score / pow(2; .) | floor % 2 | .==1) | $allergies[.]]
end
