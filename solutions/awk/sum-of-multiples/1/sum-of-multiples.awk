{
    for (i=1; i<=NF; i++)
        if ($i > 0)
            for (j=$i; j<limit; j+=$i)
                set[j] = null

    x = 0
    for (i in set) x += i
    print x
}
