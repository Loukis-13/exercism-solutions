import gleam/int
import gleam/list

pub fn is_armstrong_number(number: Int) -> Bool {
  let digits = digits_loop(number, [])
  let n = list.length(digits)

  number == list.fold(digits, 0, fn(acc, x) { acc + int.product(list.repeat(x, n)) })
}

fn digits_loop(x: Int, acc: List(Int)) -> List(Int) {
  let base = 10
  case int.absolute_value(x) < base {
    True -> [x, ..acc]
    False -> digits_loop(x / base, [x % base, ..acc])
  }
}
