import gleam/float
import gleam/int
import gleam/string

pub fn pence_to_pounds(pence: Int) -> Float {
  let tmp = int.to_float(pence)
  tmp /. 100.0
}

pub fn pounds_to_string(pounds: Float) -> String {
  let res = float.to_string(pounds)
  string.append("£", res)
}
