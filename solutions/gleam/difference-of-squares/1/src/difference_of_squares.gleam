import gleam/int

pub fn square_of_sum(n: Int) -> Int {
  let x = case int.divide({ 1 + n } * n, 2) {
    Ok(value) -> value
    Error(Nil) -> 0
  }
  x * x
}

pub fn sum_of_squares(n: Int) -> Int {
  case int.divide(n * { n + 1 } * { 2 * n + 1 }, 6) {
    Ok(value) -> value
    Error(Nil) -> 0
  }
}

pub fn difference(n: Int) -> Int {
  square_of_sum(n) - sum_of_squares(n)
}
