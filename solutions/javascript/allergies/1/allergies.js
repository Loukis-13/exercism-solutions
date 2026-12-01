export class Allergies {
  static allergens = {
    "eggs": 1,
    "peanuts": 2,
    "shellfish": 4,
    "strawberries": 8,
    "tomatoes": 16,
    "chocolate": 32,
    "pollen": 64,
    "cats": 128,
  }
  
  constructor(score) {
    this.score = score;
  }

  list() {
    return Object.keys(Allergies.allergens).filter(i => this.allergicTo(i));
  }

  allergicTo(allergie) {
    return (Allergies.allergens[allergie] & this.score) != 0;
  }
}
