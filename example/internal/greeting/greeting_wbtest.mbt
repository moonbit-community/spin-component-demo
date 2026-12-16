///|
test "greet the recipient, default only when undefined" {
  assert_eq(greeting(Ok("Ada")), (200U, "Hello, Ada!"))
  assert_eq(greeting(Err(Undefined("recipient"))), (200U, "Hello, world!"))
  assert_eq(
    greeting(Err(Provider("offline"))),
    (500U, "Could not read the recipient."),
  )
}
