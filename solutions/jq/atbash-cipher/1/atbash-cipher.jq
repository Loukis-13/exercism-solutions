(["abcdefghijklmnopqrstuvwxyz" / "", "zyxwvutsrqponmlkjihgfedcba" / ""]
  | transpose
  | map({(.[0]): (.[1])})
  | add) as $cipher
| .property as $property
| .input.phrase | gsub("\\W"; "") | ascii_downcase / "" | map($cipher[.] // .)
| if $property == "encode" then
   [_nwise(5) | join("")] | join(" ")
else
  join("")
end