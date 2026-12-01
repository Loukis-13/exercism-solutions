import gleam/int
import gleam/string
import gleam/list

pub fn convert(number: Int) -> String {
  let result = 
    list.fold([#(3, "Pling"), #(5, "Plang"), #(7, "Plong")], "", fn (acc, tuple) {
      case number % tuple.0 {
        0 -> string.append(acc, tuple.1)
        _ -> acc
      }
    })

  case string.is_empty(result) {
    True -> int.to_string(number)
    False -> result
  }
}
