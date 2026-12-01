export function valid(digitString: string): boolean {
  if (/[^\d\s]|^\s?.\s?$/.test(digitString))
    return false
  
  return digitString
    .replace(/\s/g, "")
    .split("")
    .reverse()
    .map(Number)
    .reduce(
      (acc, n, i) => acc + +(i%2 ? n*2 - (9 * Number(n>=5)) : n),
      0
    ) % 10 == 0
}
