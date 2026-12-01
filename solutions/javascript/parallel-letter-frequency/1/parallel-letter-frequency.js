export const parallelLetterFrequency = (texts) => {
  return texts
    .reduce((a, b) => a + b, "")
    .toLowerCase()
    .replace(/[!?;:,."'\(\)\-\d\s]/g, "")
    .split("")
    .reduce((obj, x) => {
      obj[x] = (obj[x] || 0) + 1
      return obj
    }, {})
};
