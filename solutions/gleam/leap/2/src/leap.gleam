pub fn is_leap_year(year: Int) -> Bool {
  let div = case year % 100 {
    0 -> 400
    _ -> 4
  }
  year % div == 0
}
