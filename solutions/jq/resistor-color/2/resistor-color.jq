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

if .property == "colors" then
  color_table | keys_unsorted
else
  color_table[.input.color]
end
