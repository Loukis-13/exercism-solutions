import gleam/int
import gleam/list

pub fn is_armstrong_number(number: Int) -> Bool {
  let digits = digits_loop(number, [])
  let n = list.length(digits)

  list.fold(digits, 0, fn(acc, x) { acc + power(x, n) }) == number
}

fn power(x: Int, n: Int) -> Int {
  case n > 1 {
    True -> x * power(x, n-1)
    False -> x
  }
}

fn digits_loop(x: Int, acc: List(Int)) -> List(Int) {
  let base = 10
  case int.absolute_value(x) < base {
    True -> [x, ..acc]
    False -> digits_loop(x / base, [x % base, ..acc])
  }
}
