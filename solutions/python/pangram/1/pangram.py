def is_pangram(sentence):
    return len({i for i in sentence.lower() if i.isalpha()}) == 26
