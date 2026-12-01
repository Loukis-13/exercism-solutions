from string import ascii_lowercase as lc, ascii_uppercase as uc

def rotate(text, key):
    return text.translate(str.maketrans(lc+uc, lc[key:]+lc[:key]+uc[key:]+uc[:key]))
