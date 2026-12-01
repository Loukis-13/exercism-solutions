import re

def decode(string):
    return re.sub(r"(\d+)(.)", lambda x: int(x[1]) * x[2], string)

def encode(string):
    return re.sub(r"(.)\1+", lambda x: str(len(x[0])) + x[1], string)
