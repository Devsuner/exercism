pub fn is_leap_year(year: Int) -> Bool {
  case year {
    yer if { yer % 400 } == 0 -> True
    yer if { { yer % 4 } == 0 } && { { yer % 100 } != 0 } -> True
    _ -> False
  }
}
