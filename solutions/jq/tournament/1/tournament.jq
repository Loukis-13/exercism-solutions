def pad_left($len):
  "\(" " * ($len - (tostring | length)))\(.)";
def pad_right($len):
  "\(.)\(" " * ($len - (tostring | length)) // "")";
def add_match($team; $result):
  .[$team] |= (. // {w: 0, l: 0, d: 0})
  | .[$team][{"1":"w","-1":"l","0":"d"}[$result|tostring]] += 1;

reduce .matches[] as $m (
  {};
  ($m | split(";") | .[2] |= {"win":1,"loss":-1,"draw":0}[.]) as $x
  | add_match($x[0]; $x[2])
  | add_match($x[1]; -$x[2])
)
| map_values(.m = (values | add) | .p = (.w*3 + .d))
| to_entries
| sort_by(-.value.p, .key)
| map(.value |= map_values(pad_left(2)))
| "Team                           | MP |  W |  D |  L |  P",
  (.[] | "\(.key | pad_right(30)) | \(.value.m) | \(.value.w) | \(.value.d) | \(.value.l) | \(.value.p)")