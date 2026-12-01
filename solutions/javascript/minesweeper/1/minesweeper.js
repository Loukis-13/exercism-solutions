export const annotate = (minefield) => {
  if (minefield.length == 0)
    return []

  const size_y = minefield.length
  const size_x = minefield[0].length
  
  let num_field = []

  for (let y=0; y<size_y; y++) {
    let line = ""
    for (let x=0; x<size_x; x++) {
      let c = 0
      for (let [a, b] of [[-1,0],[-1,1],[0,1],[1,1],[1,0],[1,-1],[0,-1],[-1,-1]]) {
        if (0 <= y+a && y+a < size_y && 0 <= x+b && x+b < size_x)
          if (minefield[y+a][x+b] == '*')
            c++
      }
      if (c > 0 && minefield[y][x] == ' ')
        line += c
      else
        line += minefield[y][x]
    }
    num_field.push(line)
  }

    return num_field
};
