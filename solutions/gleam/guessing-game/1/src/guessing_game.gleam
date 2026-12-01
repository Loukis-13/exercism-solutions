pub fn reply(guess: Int) -> String {
  case guess {
    41 | 43 -> "So close"
    x if x < 42 -> "Too low"
    x if x > 42 -> "Too high"
    _ -> "Correct"
  }
}
