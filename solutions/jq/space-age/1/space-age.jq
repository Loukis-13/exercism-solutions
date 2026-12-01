# input: a floating point number
# output: the number rounded to two decimal places
def two_decimal: ((. * 100) | round) / 100;

def age_on_planet:
  (. / 31557600) as $earth
  | {
    Earth: $earth,
    Mercury: ($earth / 0.2408467),
    Venus: ($earth / 0.61519726),
    Mars: ($earth / 1.8808158),
    Jupiter: ($earth / 11.862615),
    Saturn: ($earth / 29.447498),
    Uranus: ($earth / 84.016846),
    Neptune: ($earth / 164.79132)
  };

. as {$planet, $seconds}
| $seconds
| age_on_planet
| if . | has($planet) then
  .[$planet] | two_decimal
else
  "not a planet" | halt_error
end
