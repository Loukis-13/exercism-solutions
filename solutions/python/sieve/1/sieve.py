def primes(limit):
    x = [None, None, *range(2, limit + 1)]

    for i in x[2:]:
        if i:
            for j in range(i*2, limit+1, i):
                x[j] = None

    return [i for i in x if i]
