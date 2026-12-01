package pangram

const A_LCASE = 97
const A_UCASE = 65

func IsPangram(input string) bool {
	bits := 0

    for _, i := range input {
        if 'a' <= i && i <= 'z' {
            bits |= 1 << (i - A_LCASE)
        }
    	if 'A' <= i && i <= 'Z' {
            bits |= 1 << (i - A_UCASE)
        }
    }

    return bits == 0b00000011_11111111_11111111_11111111
}
