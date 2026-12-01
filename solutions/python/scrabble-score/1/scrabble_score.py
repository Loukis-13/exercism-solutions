LETTER_VALUES = {
    **dict.fromkeys(["A", "E", "I", "O", "U", "L", "N", "R", "S", "T"], 1),
    **dict.fromkeys(["D", "G"], 2),
    **dict.fromkeys(["B", "C", "M", "P"], 3),
    **dict.fromkeys(["F", "H", "V", "W", "Y"], 4),
    **{"K": 5},
    **dict.fromkeys(["J", "X"], 8),
    **dict.fromkeys(["Q", "Z"], 10)
}

def score(word):
    return sum(LETTER_VALUES[i.upper()] for i in word)
