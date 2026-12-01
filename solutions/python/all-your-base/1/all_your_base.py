def rebase(input_base, digits, output_base):
    if input_base < 2:
        raise ValueError("input base must be >= 2")
    if output_base < 2:
        raise ValueError("output base must be >= 2")

    num = 0

    for i in digits:
        if not 0 <= i < input_base:
            raise ValueError("all digits must satisfy 0 <= d < input base")
        
        num = num*input_base + i

    output = []

    while num:
        output.append(num % output_base)
        num //= output_base
    
    return output[::-1] or [0]
