export const rows = (num) => {
  if (num == 0)
    return []
  if (num == 1)
    return [[1]]
  
  let pyramid = [[1]];

  for (let i=1; i<num; i++) {
    let last = pyramid.at(-1);
    let one = last.slice(1);
    let two = last.slice(0, -1);
    
    pyramid.push([1, ...one.map((e, i) => e + two[i]), 1])
  }

  return pyramid;
};
