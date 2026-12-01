{
    reversed_string = ""
    for (i = length($0); i > 0; i--) {
        reversed_string = reversed_string substr($0, i, 1)
    }
    print reversed_string
}
