const values = {
    1000: "M",
    900: "CM",
    500: "D",
    400: "CD",
    100: "C",
    90: "XC",
    50: "L",
    40: "XL",
    10: "X",
    9: "IX",
    5: "V",
    4: "IV",
    1: "I"
}

const keys = Object.keys(values).sort((a, b) => b - a)

export const toRoman = (number) => {
  let res = ""

  for (let n of keys) {
    console.log(n)
    while (number >= n) {
      res += values[n]
      number -= n
    }
  }

  return res
};
