import gleam/int

pub fn secret_add(secret: Int) -> fn(Int) -> Int {
  let f = fn(x) { int.add(x, secret) }
  f
}

pub fn secret_subtract(secret: Int) -> fn(Int) -> Int {
  let f = fn(x) { int.subtract(x, secret) }
  f
}

pub fn secret_multiply(secret: Int) -> fn(Int) -> Int {
  let f = fn(x) { int.multiply(secret, x) }
  f
}

pub fn secret_divide(secret: Int) -> fn(Int) -> Int {
  let f = fn(x) {
    let res = int.divide(x, secret)
    case res {
      Error(_) -> 0
      Ok(n) -> n
    }
  }
  f
}

pub fn secret_combine(
  secret_function1: fn(Int) -> Int,
  secret_function2: fn(Int) -> Int,
) -> fn(Int) -> Int {
  let f1 = fn(x) { secret_function2(secret_function1(x)) }
  f1
}
