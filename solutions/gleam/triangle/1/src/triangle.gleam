fn triangle(a: Float, b: Float, c: Float) -> Bool {
  {a +. b +. c >. 0.0} && {a +. b >=. c} && {b +. c >=. a} && {a +. c >=. b}
}

pub fn equilateral(a: Float, b: Float, c: Float) -> Bool {
  triangle(a, b, c) && a == b && b == c
}

pub fn isosceles(a: Float, b: Float, c: Float) -> Bool {
  triangle(a, b, c) && !scalene(a, b, c)
}

pub fn scalene(a: Float, b: Float, c: Float) -> Bool {
  triangle(a, b, c) && a != b && a != c && c != b
}
