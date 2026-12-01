.phrase
| gsub(
    "\\b(?<a>x(?!r)|y(?!t)|[^aeiouqxy\\s]*(?:qu?)?)(?<b>\\S+)\\b";
    "\(.b)\(.a)ay"
  )