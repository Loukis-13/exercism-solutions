import gleam/float
import gleam/list
import gleam/int
import gleam/result

pub fn square_of_sum(n: Int) -> Int {
  list.range(1, n)
  |> int.sum()
  |> int.power(of: 2.0)
  |> result.unwrap(0.0)
  |> float.truncate()
}

pub fn sum_of_squares(n: Int) -> Int {
  list.range(1, n)
  |> list.map(fn(x) { x * x })
  |> int.sum()
}

pub fn difference(n: Int) -> Int {
  square_of_sum(n) - sum_of_squares(n)
}
