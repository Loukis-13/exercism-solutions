export const valid = (numbers) => {
  if (/[^\d\s]|^\s?.\s?$/.test(numbers))
    return false
  
  return numbers
    .replace(/\s/g, "")
    .split("")
    .reverse()
    .reduce(
      (acc, n, i) => acc + +(i%2 ? n*2 - (9 * (n>=5)) : n),
      0
    ) % 10 == 0
};
