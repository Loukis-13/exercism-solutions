def rows(letter):
    if letter == "A":
        return ["A"]
    
    size = ord(letter) * 2 - 129
    middle = size - 2
    diamond = [letter + ' '*middle + letter]
    middle -= 2

    for c in range(ord(letter)-1, 64, -1):
        if c == 65:
            row = f"{chr(c):^{size}}"
        else:
            row = f"{chr(c) + (' '*middle) + chr(c) :^{size}}"
        diamond.insert(0, row)
        diamond.append(row)
        middle -= 2

    return diamond
