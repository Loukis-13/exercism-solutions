import gleam/list
import gleam/string
import simplifile

pub fn read_emails(path: String) -> Result(List(String), Nil) {
  let assert Ok(content) = simplifile.read(path)
  content
  |> string.trim()
  |> string.split("\n")
  |> Ok
}

pub fn create_log_file(path: String) -> Result(Nil, Nil) {
  let _ = simplifile.create_file(path)
  Ok(Nil)
}

pub fn log_sent_email(path: String, email: String) -> Result(Nil, Nil) {
  let _ = simplifile.append(path, email <> "\n")
  Ok(Nil)
}

pub fn send_newsletter(
  emails_path: String,
  log_path: String,
  send_email: fn(String) -> Result(Nil, Nil),
) -> Result(Nil, Nil) {
  let assert Ok(emails) = read_emails(emails_path)
  let _ = create_log_file(log_path)

  list.each(emails, fn (email) {
    case send_email(email) {
      Ok(Nil) -> log_sent_email(log_path, email)
      _ -> Ok(Nil)
    }
  })
  Ok(Nil)
}
