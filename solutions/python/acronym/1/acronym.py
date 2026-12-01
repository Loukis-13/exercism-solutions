def abbreviate(words):
    return "".join(i.strip("_")[0] for i in words.replace("-", " ").split()).upper()
