BEGIN { 
    FS = ""
    openers[")"] = "("
    openers["]"] = "["
    openers["}"] = "{"
}
{
    c = 0
    for (i=1; i<=length; i++) {
        if ($i ~ /[\(\[\{]/) history[++c] = $i
        if ($i ~ /[\)\]\}]/) {
            if (history[c] == openers[$i])
                c--
            else { 
                print "false"
                next
            }
        }
    }

    print c ? "false" : "true"
}
