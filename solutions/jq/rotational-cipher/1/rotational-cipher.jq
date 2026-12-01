.shiftKey as $shiftKey
| .text
| explode
| map(if (. >= 97 and . <= 122) then
        (. - 97 + $shiftKey) % 26 + 97
      elif (. >= 65 and . <= 90) then
        (. - 65 + $shiftKey) % 26 + 65
      end)
| implode
