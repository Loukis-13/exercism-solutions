import random

def dice_result():
    return sum(sorted(random.sample(range(1, 7), k=4))[1:])

def modifier(n):
    return (n - 10) // 2

class Character:
    def __init__(self):
        self.strength = dice_result()
        self.dexterity = dice_result()
        self.constitution = dice_result()
        self.intelligence = dice_result()
        self.wisdom = dice_result()
        self.charisma = dice_result()
        self.hitpoints = 10 + modifier(self.constitution)

    def ability(self):
        return self.strength
