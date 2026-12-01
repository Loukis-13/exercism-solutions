def scores:
  if test("A|E|I|O|U|L|N|R|S|T") then 1
  elif test("D|G")               then 2
  elif test("B|C|M|P")           then 3
  elif test("F|H|V|W|Y")         then 4
  elif test("K")                 then 5
  elif test("J|X")               then 8
  elif test("Q|Z")               then 10
  end;

.word
| ascii_upcase / ""
| reduce .[] as $i (0; . + ($i | scores))
