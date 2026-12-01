BEGIN {
    actions[1] = "wink"
    actions[2] = "double blink"
    actions[4] = "close your eyes"
    actions[8] = "jump"
}
{
    split((and($1, 16) ? "8 4 2 1" : "1 2 4 8"), seq, " ")

    for (i in seq)
        if (and($1, seq[i]))
            x = x "," actions[seq[i]]
    
    print substr(x, 2, length(x))
}
