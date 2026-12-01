gsub("\\s"; "")
| if length > 1 and test("^\\d+$") then
  (. / "") as $string
  | (length % 2) as $r
  | reduce range(length) as $i (
    0;
    . + ($string[$i] | tonumber | if $i%2 == $r then (.*2 | if .>9 then .-9 end) end)
  )
  | . % 10 == 0
else
  false
end
