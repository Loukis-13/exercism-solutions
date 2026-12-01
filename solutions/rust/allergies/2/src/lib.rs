pub struct Allergies {
    score: u32,
}

#[derive(Debug, PartialEq, Eq, Clone, Copy)]
pub enum Allergen {
    Eggs = 1,
    Peanuts = 2,
    Shellfish = 4,
    Strawberries = 8,
    Tomatoes = 16,
    Chocolate = 32,
    Pollen = 64,
    Cats = 128,
}

static ALLERGENS: [Allergen; 8] = [Allergen::Cats, Allergen::Pollen, Allergen::Chocolate, Allergen::Tomatoes, Allergen::Strawberries, Allergen::Shellfish, Allergen::Peanuts, Allergen::Eggs];

impl Allergies {
    pub fn new(score: u32) -> Self {
        Allergies {score: score & 0xFF}
    }

    pub fn is_allergic_to(&self, allergen: &Allergen) -> bool {
        *allergen as u32 & self.score != 0
    }

    pub fn allergies(&self) -> Vec<Allergen> {
        let mut score = self.score;

        ALLERGENS
            .into_iter()
            .filter(|i| {
                let x = *i as u32;
                if x <= score {
                    score -= x;
                    true
                } else {
                    false
                }
            })
            .collect::<_>()
    }
}
