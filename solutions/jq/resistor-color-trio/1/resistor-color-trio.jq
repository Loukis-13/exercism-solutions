def color_table:
  {
    black: 0,
    brown: 1,
    red: 2,
    orange: 3,
    yellow: 4,
    green: 5,
    blue: 6,
    violet: 7,
    grey: 8,
    white: 9
  };

def metric_prefixes:
  if . == 1 then "kilo"
  elif . == 2 then "mega"
  elif . == 3 then "giga"
  else ""
  end;

.colors
| map(color_table[.])
| ((.[2] + 1) / 3 | floor) as $potency
| ((.[0] * 10 + .[1]) * pow(10; .[2])) as $ohms
| {
  value: ($ohms / pow(1000; $potency)),
  unit: (($potency | metric_prefixes) + "ohms")
}