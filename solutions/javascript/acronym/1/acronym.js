export const parse = (phrase) => phrase.replace(/-|_/, " ").split(" ").map(i => i[0]).join("").toUpperCase()
