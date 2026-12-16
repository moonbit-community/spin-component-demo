///|
pub async fn greet() -> (UInt32, String) {
  greeting(@variables.get("recipient"))
}

///|
fn greeting(recipient : Result[String, @variables.Error_]) -> (UInt32, String) {
  match recipient {
    Ok(name) => (200U, "Hello, \{name}!")
    Err(Undefined(_)) => (200U, "Hello, world!")
    Err(_) => (500U, "Could not read the recipient.")
  }
}
