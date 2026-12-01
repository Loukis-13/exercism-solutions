import re

def pigfy(word):
    if re.match(r"^([aeiou]|xr|yt)\w*$", word):
        pattern = r"^((?:[aeiou]|xr|yt)\w*)()$"
    elif re.match(r"^[^aeiou]*qu\w*$", word):
        pattern = r"^([^aeiou]*qu)(\w*)$"
    elif re.match(r"^[^aeiou]+y\w*$", word):
        pattern = r"^([^aeiou]+)(y\w*)$"
    elif re.match(r"^[^aeiou]+\w*$", word):
        pattern = r"^([^aeiou]+)(\w*)$"
        
    return re.sub(pattern, r"\2\1ay", word)

def translate(text):
    return " ".join(map(pigfy, text.split(" ")))
