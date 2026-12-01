{value, prime: 2, factors : []}
| until(.value % .prime != 0; .value /= .prime | .factors += [.prime])
| .prime += 1
| until(.value == 1;
        if .value % .prime == 0 then
          .value /= .prime | .factors += [.prime]
        else
          .prime += 2
        end)
| .factors