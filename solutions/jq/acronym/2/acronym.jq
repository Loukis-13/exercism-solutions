.phrase
| ascii_upcase
| gsub("'|_"; "")
| [scan("\\b[A-Z]")]
| add