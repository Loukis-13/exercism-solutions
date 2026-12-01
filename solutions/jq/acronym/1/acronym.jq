.phrase
| gsub("-|_"; " ")
| ascii_upcase
| . / " "
| map(.[0:1])
| join("")