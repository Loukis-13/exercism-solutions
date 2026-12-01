import gleam/list
import gleam/string
import gleam/int

pub type School = List(#(Int, String))

pub fn create() -> School {
  []
}

pub fn roster(school: School) -> List(String) {
  school
  |> list.sort(fn (a, b) { string.compare(a.1, b.1) })
  |> list.sort(fn (a, b) { int.compare(a.0, b.0) })
  |> list.map(fn(student) { student.1 })
}

pub fn add(
  to school: School,
  student student: String,
  grade grade: Int,
) -> Result(School, Nil) {
  case list.any(school, fn (s) { s.1 == student }) {
    False -> Ok(list.append(school, [#(grade, student)]))
    True -> Error(Nil)
  }
}

pub fn grade(school: School, desired_grade: Int) -> List(String) {
  school
  |> list.filter(fn (student) { student.0 == desired_grade })
  |> list.map(fn( student) { student.1 })
  |> list.sort(string.compare)
}
