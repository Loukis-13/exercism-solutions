{
    gsub("\\s", "")

    if (/^0$|[^0-9]/) { 
        print "false"
        exit 0
    }

    rest = length % 2
    for (i=length; i!=0; i--) {
        if ((i + rest) % 2) {
            sum += substr($0, i, 1) * 2
            if (substr($0, i, 1) >= 5)
                sum -= 9
        } else {
            sum += substr($0, i, 1)
        }
    }

    print (sum % 10 == 0) ? "true" : "false"
}
