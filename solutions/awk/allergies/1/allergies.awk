BEGIN {
    FS = ","

    split("eggs peanuts shellfish strawberries tomatoes chocolate pollen cats", list_allergies, " ")

    allergies["eggs"] = 1
    allergies["peanuts"] = 2
    allergies["shellfish"] = 4
    allergies["strawberries"] = 8
    allergies["tomatoes"] = 16
    allergies["chocolate"] = 32
    allergies["pollen"] = 64
    allergies["cats"] = 128
}
$2 == "allergic_to" {
    print and($1, allergies[$3]) != 0 ? "true" : "false"
}
$2 == "list" {
    for (i = 1; i<=8; i++)
        if (and($1, allergies[list_allergies[i]]) != 0)
            if (c++ == 0)
                printf "%s", list_allergies[i]
            else
                printf ",%s", list_allergies[i]
}