def table:
  {G: "C",
   C: "G",
   T: "A",
   A: "U"};

def toRna:
  split("") | map(table[.]) | join("");
