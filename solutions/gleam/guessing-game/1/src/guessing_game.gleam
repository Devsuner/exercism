pub fn reply(guess: Int) -> String {
  case guess {
    42 -> "Correct"
    one if { one == 41 || one == 43 } -> "So close"
    low if low < 41 -> "Too low"
    high if high > 43 -> "Too high"
    _ -> "Unreachable"
  }
}
