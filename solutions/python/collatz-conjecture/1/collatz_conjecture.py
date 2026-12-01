def steps(number):
    if number < 1 or not isinstance(number, int):
        raise ValueError("Only positive integers are allowed")
        
    c = 0
    
    while number > 1:
        if number % 2 == 0:
            number = number / 2
        else:
            number = number * 3 + 1

        c = c + 1

    return c
