export const isArmstrongNumber = (num) => {
  let list = String(num).split('');
  let exp = list.length;
  
  return num == list.reduce((acc, x) => acc + Math.pow(x, exp), 0)
};
