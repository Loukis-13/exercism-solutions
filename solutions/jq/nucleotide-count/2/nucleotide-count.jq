if .strand | test("^[ACTG]*$") | not then
  "Invalid nucleotide in strand" | halt_error
else
  reduce (.strand | split(""))[] as $x
  ({"A":0,"C":0,"G":0,"T":0}; .[$x] += 1)
end
