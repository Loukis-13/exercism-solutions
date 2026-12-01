def spiral_matrix(size):
    matrix = [[None]*size for _ in range(size)]
    dir = "R"
    y, x = 0, 0

    next_dir = {
        "R": "D",
        "D": "L",
        "L": "U",
        "U": "R",
    }

    run = size
    dist = run
    clock = True
    
    for i in range(1, size**2+1):
        matrix[y][x] = i

        dist -= 1
        if dist == 0:
            dir = next_dir[dir]
            if clock:
                run -= 1
            dist = run
            clock = not clock
        
        match dir:
            case "R":
                x += 1
            case "D":
                y += 1
            case "L":
                x -= 1
            case "U":
                y -= 1

    return matrix
