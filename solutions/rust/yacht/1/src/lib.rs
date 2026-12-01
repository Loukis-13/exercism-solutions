#[derive(Debug)]
pub enum Category {
    Ones,
    Twos,
    Threes,
    Fours,
    Fives,
    Sixes,
    FullHouse,
    FourOfAKind,
    LittleStraight,
    BigStraight,
    Choice,
    Yacht,
}

type Dice = [u8; 5];

pub fn score(dice: Dice, category: Category) -> u8 {
    let mut sorted_dice = dice;
    sorted_dice.sort_unstable();
    
    match category {
        Category::Ones => dice.iter().filter(|&&x| x == 1).sum(),
        Category::Twos => dice.iter().filter(|&&x| x == 2).sum(),
        Category::Threes => dice.iter().filter(|&&x| x == 3).sum(),
        Category::Fours => dice.iter().filter(|&&x| x == 4).sum(),
        Category::Fives => dice.iter().filter(|&&x| x == 5).sum(),
        Category::Sixes => dice.iter().filter(|&&x| x == 6).sum(),
        Category::FullHouse => {
            let counts = dice.iter().fold([0;6], |mut acc, &x| {
                acc[(x - 1) as usize] += 1;
                acc
            });
            if counts.iter().filter(|&&x| x == 2).count() == 1 && counts.iter().filter(|&&x| x == 3).count() == 1 {
                dice.into_iter().sum()
            } else {
                0
            }
        },
        Category::FourOfAKind => {
            let counts = dice.iter().fold([0;6], |mut acc, &x| {
                acc[(x - 1) as usize] += 1;
                acc
            });
            if let Some(val) = counts.iter().position(|&x| dbg!(x) >= 4) {
                (val as u8 + 1) * 4
            } else {
                0
            }
        },
        Category::LittleStraight => if sorted_dice == [1, 2, 3, 4, 5] {30} else {0},
        Category::BigStraight => if sorted_dice == [2, 3, 4, 5, 6] {30} else {0},
        Category::Choice => dice.into_iter().sum(),
        Category::Yacht => if dice.iter().all(|&x| x == dice[0]) {50} else {0},
        _ => 0
    }
}
