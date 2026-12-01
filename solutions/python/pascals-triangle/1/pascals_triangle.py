import sys

def rows(row_count):
    if row_count < 0:
        raise ValueError("number of rows is negative")
    if row_count >= sys.getrecursionlimit():
        raise RecursionError("maximum recursion depth exceeded")

    pyramid = []
    
    for i in range(row_count):
        row = [1] * (i + 1)
        for j in range(1, i):
            row[j] = pyramid[-1][j] + pyramid[-1][j - 1]
        pyramid.append(row)

    return pyramid
