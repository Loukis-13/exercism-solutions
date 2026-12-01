.phrase
| [scan("(?<!')(?:\\b|_)([A-Z])"; "i")[0]]
| add
| ascii_upcase