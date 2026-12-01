function permutate(inputArr) {
  let result = [];

  const permute = (arr, m = []) => {
    if (arr.length === 0) {
      result.push(m)
    } else {
      for (let i = 0; i < arr.length; i++) {
        let curr = arr.slice();
        let next = curr.splice(i, 1);
        permute(curr.slice(), m.concat(next))
      }
    }
  }

  permute(inputArr)

  return result;
}

export class ZebraPuzzle {
  constructor() {
    const nationalities = ['Englishman', 'Spaniard', 'Japanese']
    const colors = ['ivory', 'green', 'red']
    const drinks = ['orange juice', 'water']
    const smokes = ['Chesterfields', 'Parliaments', 'Old Gold', 'Lucky Strike']
    const pets = ['fox', 'dog', 'snails', 'zebra']

    for (let [n1, n2, n3] of permutate(nationalities))
      for (let [c1, c2, c3] of permutate(colors))
        for (let [d1, d2] of permutate(drinks))
          for (let [s1, s2, s3, s4] of permutate(smokes))
            for (let [p1, p2, p3, p4] of permutate(pets)) {
              let houses = [
                {
                  color: "yellow",
                  nationality: "Norwegian",
                  drinks: d1, // orange juice
                  smokes: "Kools",
                  pet: p1, // fox
                },
                {
                  color: "blue",
                  nationality: "Ukrainian",
                  drinks: "tea",
                  smokes: s1, // Chesterfields
                  pet: "horse",
                },
                {
                  color: c1, // ivory, red
                  nationality: n1, // Spaniard, Japanese, Englishman
                  drinks: "milk",
                  smokes: s2, // Chesterfields, Parliaments, Old Gold
                  pet: p2, // dog, fox, snails
                },
                {
                  color: c2, // ivory, green
                  nationality: n2, // Spaniard, Japanese
                  drinks: "coffee",
                  smokes: s3, // Chesterfields, Parliaments, Old Gold
                  pet: p3, // dog, fox, snails
                },
                {
                  color: c3, // ivory, red
                  nationality: n3, // Englishman
                  drinks: d2, // orange juice
                  smokes: s4, // Chesterfields, Old Gold
                  pet: p4, // fox, snails
                },
              ]

              try {
                if ((houses.find(house => house.nationality == 'Englishman').color == 'red') &&
                    (houses.find(house => house.nationality == 'Spaniard').pet == 'dog') &&
                    (houses.find(house => house.color == 'green').drinks == 'coffee') &&
                    (houses.find(house => house.nationality == 'Ukrainian').drinks == 'tea') &&
                    (houses[houses.findIndex(house => house.color == 'green') + 1].color == 'ivory') &&
                    (houses.find(house => house.smokes == 'Old Gold').pet == 'snails') &&
                    (houses.find(house => house.smokes == 'Kools').color == 'yellow') &&
                    (houses[2].drinks == 'milk') &&
                    (houses[0].nationality == 'Norwegian') &&
                    ((houses[houses.findIndex(house => house.smokes == 'Chesterfields') + 1].pet == 'fox') ||
                     (houses[houses.findIndex(house => house.smokes == 'Chesterfields') - 1].pet == 'fox')) &&
                    ((houses[houses.findIndex(house => house.pet == 'horse') + 1].smokes == 'Kools') ||
                     (houses[houses.findIndex(house => house.pet == 'horse') - 1].smokes == 'Kools')) &&
                    (houses.find(house => house.smokes == 'Lucky Strike').drinks == 'orange juice') &&
                    (houses.find(house => house.nationality == 'Japanese').smokes == 'Parliaments') &&
                    ((houses[houses.findIndex(house => house.nationality == 'Norwegian') + 1].color == 'blue') ||
                     (houses[houses.findIndex(house => house.nationality == 'Norwegian') - 1].color == 'blue'))
                   ) {
                  this.houses = houses
                  return
                }
              } catch (ex) {}
    }
    
    throw new Error("crap")
  }

  waterDrinker() {
    return this.houses.find(house => house.drinks == 'water').nationality
  }

  zebraOwner() {
    return this.houses.find(house => house.pet == 'zebra').nationality
  }
}
