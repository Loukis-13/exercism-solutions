{
    print "One for " ($0 ? $0 : "you") ", one for me."
    c = 1
}
END { if (c == 0) print "One for you, one for me." }
