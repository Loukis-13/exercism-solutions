{
    gsub(/-| /, "")
    $0 = tolower($0)

    for (i=1; i <= length($0); i++) {
        c = substr($0, i, 1)
        
        if (count[c] == 1) {
            print "false"
            exit 0
        }

        count[c] = 1
    }
    
    print "true"
}
