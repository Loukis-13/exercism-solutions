def bottles:
  if . > 2 then
    "\(.) bottles of beer on the wall, \(.) bottles of beer.",
    "Take one down and pass it around, \(.-1) bottles of beer on the wall."
  elif . == 2 then
    "2 bottles of beer on the wall, 2 bottles of beer.",
    "Take one down and pass it around, 1 bottle of beer on the wall."
  elif . == 1 then
    "1 bottle of beer on the wall, 1 bottle of beer.",
    "Take it down and pass it around, no more bottles of beer on the wall."
  elif . == 0 then
    "No more bottles of beer on the wall, no more bottles of beer.",
    "Go to the store and buy some more, 99 bottles of beer on the wall."
  end
;

[range(.startBottles; .startBottles - .takeDown; -1)]
| map((. | bottles), "")[:-1]