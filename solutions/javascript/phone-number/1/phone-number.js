//
// This is only a SKELETON file for the 'Phone Number' exercise. It's been provided as a
// convenience to get you started writing code faster.
//

export const clean = (number) => {
  if (number.match(/[a-zA-Z]/))
    throw new Error("Letters not permitted")
  if (number.match(/[^a-zA-Z0-9+\-.\(\) ]/))
    throw new Error("Punctuations not permitted")

  let n = number.match(/\d/g)
  if (n.length < 10)
    throw new Error("Incorrect number of digits")
  if (n.length > 11)
    throw new Error("More than 11 digits")
  if (n.length == 11 && n[0] != "1")
    throw new Error("11 digits must start with 1")

  n = number.match(/1?(\d{3}).*(\d{3}).*(\d{4}).*$/)
  if (n[1][0] == "0")
    throw new Error("Area code cannot start with zero")
  if (n[1][0] == "1")
    throw new Error("Area code cannot start with one")
  if (n[2][0] == "0")
    throw new Error("Exchange code cannot start with zero")
  if (n[2][0] == "1")
    throw new Error("Exchange code cannot start with one")

  return `${n[1]}${n[2]}${n[3]}`
};
