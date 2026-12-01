import re

def response(hey_bob):
    if re.match(r"^[^a-z]+[A-Z][^a-z?]+\?$", hey_bob):
        return "Calm down, I know what I'm doing!"
    elif re.match(r".+\?\s*$", hey_bob):
        return "Sure."
    elif re.match(r"^[^a-z]+[A-Z][^a-z?]+$", hey_bob):
        return "Whoa, chill out!"
    elif re.match(r"^\s*$", hey_bob):
        return "Fine. Be that way!"
    else:
        return "Whatever."
