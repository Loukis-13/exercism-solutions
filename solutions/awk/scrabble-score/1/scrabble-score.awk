{
    sum = 0
    for (i=1; i<=length; i++) sum += scores(substr($0, i, 1))
    print toupper($0) "," sum
}

function scores(char) {
    IGNORECASE = 1
    if (char ~ /A|E|I|O|U|L|N|R|S|T/) return 1
    else if (char ~ /D|G/)            return 2
    else if (char ~ /B|C|M|P/)        return 3
    else if (char ~ /F|H|V|W|Y/)      return 4
    else if (char ~ /K/)              return 5
    else if (char ~ /J|X/)            return 8
    else if (char ~ /Q|Z/)            return 10
}