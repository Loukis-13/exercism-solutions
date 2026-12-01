actions = ["jump", "close your eyes", "double blink", "wink"]

def commands(binary_str):
    return [actions[i] for i, v in enumerate(binary_str[1:]) if v == "1"][::-1 if binary_str[0] == "0" else 1]
