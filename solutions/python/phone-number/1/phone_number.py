import re

class PhoneNumber:
    def __init__(self, number):
        if re.search(r"[a-zA-Z]", number):
            raise ValueError("letters not permitted")
        if re.search(r"[^a-zA-Z0-9+\-.\(\) ]", number):
            raise ValueError("punctuations not permitted")
            
        n = re.findall(r"\d", number)
        if len(n) < 10:
            raise ValueError("must not be fewer than 10 digits")
        if len(n) > 11:
            raise ValueError("must not be greater than 11 digits")
        if len(n) == 11 and n[0] != "1":
            raise ValueError("11 digits must start with 1")
        if len(n) < 10:
            raise ValueError("")
        
        n = re.search(r"1?(\d{3}).*(\d{3}).*(\d{4}).*$", number)
        print(n)
        if n[1][0] == "0":
            raise ValueError("area code cannot start with zero")
        if n[1][0] == "1":
            raise ValueError("area code cannot start with one")
        if n[2][0] == "0":
            raise ValueError("exchange code cannot start with zero")
        if n[2][0] == "1":
            raise ValueError("exchange code cannot start with one")
            
        self.number = f"{n[1]}{n[2]}{n[3]}"
        self.area_code = n[1]

    def pretty(self):
        return f"({self.number[0:3]})-{self.number[3:6]}-{self.number[6:]}"
