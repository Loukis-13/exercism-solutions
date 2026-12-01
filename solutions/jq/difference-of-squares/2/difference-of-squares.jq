[range(.input.number + 1)] as $range
| if .property != "sumOfSquares" then ($range | pow(add; 2)) else 0 end
  - if .property != "squareOfSum" then ($range | map(.*.) | add) else 0 end
| abs