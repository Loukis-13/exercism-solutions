.heyBob |
if . | test("^[^a-z]+[A-Z][^a-z?]+\\?$") then
  "Calm down, I know what I'm doing!"
elif . | test(".+\\?\\s*$") then
  "Sure."
elif . | test("^[^a-z]+[A-Z][^a-z?]+$") then
  "Whoa, chill out!"
elif . | test("^\\s*$") then
  "Fine. Be that way!"
else
  "Whatever."
end