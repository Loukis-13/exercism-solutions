class Allergies:
    alergia = {
        "eggs":         0b00000001,
        "peanuts":      0b00000010,
        "shellfish":    0b00000100,
        "strawberries": 0b00001000,
        "tomatoes":     0b00010000,
        "chocolate":    0b00100000,
        "pollen":       0b01000000,
        "cats":         0b10000000,
    }

    def __init__(self, score):
        self.score = score

    def allergic_to(self, item):
        return Allergies.alergia[item] & self.score != 0
       
    @property
    def lst(self):
        return [i for i in Allergies.alergia if self.allergic_to(i)]
