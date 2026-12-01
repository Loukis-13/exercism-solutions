import gleam/list

pub const new_list = list.new

pub const add_language = list.prepend

pub const count_languages = list.length

pub const reverse_list = list.reverse

pub fn existing_list() -> List(String) {
  ["Gleam", "Go", "TypeScript"]
}

pub fn exciting_list(languages: List(String)) -> Bool {
  case languages {
    ["Gleam", ..] -> True
    [_, "Gleam"] | [_, "Gleam", _] -> True
    _ -> False
  }
}
