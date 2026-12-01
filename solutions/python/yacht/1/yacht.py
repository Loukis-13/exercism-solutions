import sys

yacht = sys.modules[__name__]

YACHT = 0
ONES = 1
TWOS = 2
THREES = 3
FOURS = 4
FIVES = 5
SIXES = 6
FULL_HOUSE = 7
FOUR_OF_A_KIND = 8
LITTLE_STRAIGHT = 9
BIG_STRAIGHT = 10
CHOICE = 11

def score(dice, category):
    match category:
        case yacht.YACHT:
            return len(set(dice)) == 1 and 50
        case yacht.ONES:
            return dice.count(1) * 1
        case yacht.TWOS:
            return dice.count(2) * 2
        case yacht.THREES:
            return dice.count(3) * 3
        case yacht.FOURS:
            return dice.count(4) * 4
        case yacht.FIVES:
            return dice.count(5) * 5
        case yacht.SIXES:
            return dice.count(6) * 6
        case yacht.FULL_HOUSE:
            return len(set(dice)) == 2 and 2 <= dice.count(dice[0]) <= 3 and sum(dice)
        case yacht.FOUR_OF_A_KIND:
            dice.sort()
            return (dice.count(dice[0]) >= 4 and dice[0] * 4) or (dice.count(dice[4]) >= 4 and dice[4] * 4)
        case yacht.LITTLE_STRAIGHT:
            return sorted(dice) == [1, 2, 3, 4, 5] and 30
        case yacht.BIG_STRAIGHT:
            return sorted(dice) == [2, 3, 4, 5, 6] and 30
        case yacht.CHOICE:
            return sum(dice)
        case _:
            return 0
