drops = {
    3: "Pling",
    5: "Plang",
    7: "Plong",
}

def convert(number):
    return "".join(drops[k] for k in drops if number % k == 0) or str(number)