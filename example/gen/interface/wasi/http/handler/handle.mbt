///|
pub async fn handle(
  request : @types.Request,
  _background_group : @async-core.TaskGroup[Unit],
) -> Result[@types.Response, @types.ErrorCode] {
  request.drop()
  let (status, text) = @greeting.greet()
  let body = @async-core.Stream::produce(sink => {
    ignore(sink.write_all_bytes(@utf8.encode(text)))
    sink.close()
  })
  let (response, sent) = @types.Response::new(
    @types.Fields::fields(),
    Some(body),
    @async-core.Future::ready(Ok(None)),
  )
  sent.drop_sync()
  guard response.set_status_code(status) is Ok(_) else {
    response.drop()
    return Err(InternalError(None))
  }
  Ok(response)
}
