import gleam/string

pub fn convert(number: Int) -> String {
  do_convert(number, "")
}

fn do_convert(n: Int, acc: String) -> String {
  case n {
    _ if n >= 1000 -> {
      let count = n / 1000
      let rest = n % 1000
      do_convert(rest, acc <> string.repeat("M", count))
    }

    _ if n >= 100 -> {
      let hundred = n - n % 100
      let rest = n % 100

      let added = case hundred {
        900 -> "CM"
        500 -> "D"
        400 -> "CD"
        _ if hundred > 500 ->
          string.append("D", string.repeat("C", { hundred - 500 } / 100))
        _ -> string.repeat("C", hundred / 100)
      }
      do_convert(rest, acc <> added)
    }

    _ if n >= 10 -> {
      let tened = n - n % 10
      let rest = n % 10
      let added = case tened {
        90 -> "XC"
        50 -> "L"
        40 -> "XL"
        _ if tened > 50 -> {
          string.append("L", string.repeat("X", { tened - 50 } / 10))
        }
        _ -> string.repeat("X", n / 10)
      }
      do_convert(rest, acc <> added)
    }

    _ if n > 0 -> {
      let added = case n {
        9 -> "IX"
        5 -> "V"
        4 -> "IV"
        _ if n > 5 -> {
          string.append("V", string.repeat("I", n - 5))
        }
        _ -> string.repeat("I", n)
      }
      do_convert(0, acc <> added)
    }

    _ -> acc
  }
}
