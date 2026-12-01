def rows(row_count):
    if row_count < 0:
        raise ValueError("number of rows is negative")

    if row_count > 0:
        pyramid = rows(row_count - 1)
        pyramid.append([sum(pyramid[-1][j-1:j+1]) if 0 < j < row_count-1 else 1 for j in range(row_count)])
    else:
        pyramid = []

    return pyramid
