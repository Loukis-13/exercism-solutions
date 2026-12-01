def annotate(minefield):
    if minefield == []:
        return []
    
    if len(set(map(len, minefield))) != 1:
        raise ValueError("The board is invalid with current input.")

    minefield = [[*i] for i in minefield]
    num_field = [[*i] for i in minefield]

    size_y = len(minefield)
    size_x = len(minefield[0])

    for y in range(size_y):
        for x in range(size_x):
            c = 0
            for (a, b) in ((-1,0),(-1,1),(0,1),(1,1),(1,0),(1,-1),(0,-1),(-1,-1)):
                if 0 <= y+a < size_y and 0 <= x+b < size_x:
                    if minefield[y+a][x+b] == '*':
                        c += 1
                    elif minefield[y+a][x+b] != ' ':
                        raise ValueError("The board is invalid with current input.")
            if c > 0 and minefield[y][x] == ' ':
                num_field[y][x] = str(c)

    return [*map(''.join, num_field)]