def measure(bucket_one, bucket_two, goal, start_bucket):
    queue = []
    visited = set()

    if start_bucket == "one":
        queue = [(bucket_one, 0, 1)]
        visited = {(0, bucket_two),}
    else:
        queue = [(0, bucket_two, 1)]
        visited = {(bucket_one, 0),}

    for (b1, b2, steps) in queue:
        if (b1, b2) in visited:
            continue
        visited.add((b1, b2))

        if b1 == goal:
            return (steps, "one", b2)
        if b2 == goal:
            return (steps, "two", b1)

        steps += 1

        fill_one = min(b1+b2, bucket_one)
        fill_two = min(b1+b2, bucket_two)
        
        queue.append((bucket_one, b2, steps))
        queue.append((b1, bucket_two, steps))
        queue.append((fill_one, b1+b2-fill_one, steps))
        queue.append((b1+b2-fill_two, fill_two, steps))
        queue.append((0, b2, steps))
        queue.append((b1, 0, steps))

    raise ValueError("Panic")
