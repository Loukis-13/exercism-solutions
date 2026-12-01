import gleam/int
import gleam/list
import gleam/string

pub fn convert(number: Int) -> String {
  let result = 
    list.fold([#(3, "Pling"), #(5, "Plang"), #(7, "Plong")], "", fn (acc, tuple) {
      case number % tuple.0 {
        0 -> string.append(acc, tuple.1)
        _ -> acc
      }
    })

  case result {
    "" -> int.to_string(number)
    _ -> result
  }
}
