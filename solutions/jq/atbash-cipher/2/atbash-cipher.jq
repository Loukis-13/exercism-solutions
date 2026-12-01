.property as $p
| .input.phrase
| ascii_downcase
| gsub("\\W"; "")
| explode
| map(if (. >= 97 and . <= 122) then 219 - . end)
| implode
| if $p == "encode" then gsub("(?<c>\\w{5})(?!$)"; .c+" ") end
