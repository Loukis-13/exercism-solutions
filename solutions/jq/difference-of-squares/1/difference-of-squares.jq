def squareOfSum(n):
  [range(n+1)] | pow(add; 2)
;

def sumOfSquares(n):
  [range(n+1)] | map(pow(.; 2)) | add
;

.input.number as $n
| if .property == "squareOfSum" then
    squareOfSum($n)
  elif .property == "sumOfSquares" then
    sumOfSquares($n)
  else
    squareOfSum($n) - sumOfSquares($n)
  end