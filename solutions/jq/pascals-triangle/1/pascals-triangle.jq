def pascal:
  . as $x
  | $x[1:] as $y
  | [1] + [range($y | length) | $x[.] + $y[.]] + [1]
  ;

[.count, [1]]
| [while(.[0] > 0; [.[0] - 1, (.[1] | pascal)])| .[1]]
