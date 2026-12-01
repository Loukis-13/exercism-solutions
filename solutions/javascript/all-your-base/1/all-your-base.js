export const convert = (digits, input_base, output_base) => {
    if (input_base < 2)
        throw new Error("Wrong input base")
    if (output_base < 2)
        throw new Error("Wrong output base")
    if (digits.length == 0 || (digits.length > 1 && digits[0] == 0))
        throw new Error("Input has wrong format")

    let num = 0

    for (const i of digits) {
        if (i < 0 || i >= input_base)
            throw new Error("Input has wrong format")
        
        num = num*input_base + i
    }

    if (num == 0)
        return [0]

    let output = []

    while (num) {
        output.push(num % output_base)
        num = Math.floor(num / output_base)
    }
    
    return output.reverse()
};
