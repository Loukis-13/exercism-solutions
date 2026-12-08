pub type Error {
  NonPositiveNumber
}

pub fn steps(number: Int) -> Result(Int, Error) {
  do_steps(number, 0)
}

fn do_steps(number: Int, n: Int) -> Result(Int, Error) {
  case number {
    x if x <= 0 -> Error(NonPositiveNumber)
    1 -> Ok(n)
    x if x%2 == 0 -> do_steps(number/2, n+1)
    _ -> do_steps(number*3+1, n+1)
  }
}
