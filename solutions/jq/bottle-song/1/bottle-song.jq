def n_name:
  ["no", "One", "Two", "Three", "Four", "Five", "Six", "Seven", "Eight", "Nine", "Ten"][.]
  ;
def plural:
  if . != 1 then "s" else "" end
  ;

.startBottles as $startBottles
| .takeDown as $takeDown
| [range($startBottles; $startBottles - $takeDown; -1)
  | "\(n_name) green bottle\(plural) hanging on the wall,",
    "\(n_name) green bottle\(plural) hanging on the wall,",
    "And if one green bottle should accidentally fall,",
    "There'll be \(.-1 | n_name | ascii_downcase) green bottle\(.-1 | plural) hanging on the wall.",
    ""][:-1]