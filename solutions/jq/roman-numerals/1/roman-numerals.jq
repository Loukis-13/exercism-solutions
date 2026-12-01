def table:
  [["I", "II", "III", "IV", "V", "VI", "VII", "VIII", "IX"],
   ["X", "XX", "XXX", "XL", "L", "LX", "LXX", "LXXX", "XC"],
   ["C", "CC", "CCC", "CD", "D", "DC", "DCC", "DCCC", "CM"],
   ["M", "MM", "MMM"]]
;

.number
| tostring / ""
| map(tonumber)
| reverse
| to_entries
| map(select(.value != 0))
| map(table[.key][.value - 1])
| reverse
| join("")
