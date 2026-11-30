import gleam/string

pub fn message(log_line: String) -> String {
  // "[WARNING]:  Disk almost full\r\n"
  let tmp = case log_line {
    "[WARNING]:" <> need -> need
    "[INFO]:" <> need -> need
    "[ERROR]:" <> need -> need
    _ -> log_line
  }

  string.trim(tmp)
}

pub fn log_level(log_line: String) -> String {
  case log_line {
    "[WARNING]:" <> _ -> "warning"
    "[ERROR]:" <> _ -> "error"
    _ -> "info"
  }
}

pub fn reformat(log_line: String) -> String {
  message(log_line) <> " (" <> log_level(log_line) <> ")"
}
