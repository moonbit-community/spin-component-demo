///|
test "canonical realloc preserves the shared prefix when growing and shrinking" {
  let p = @ffi.cabi_realloc(0, 0, 4, 4)
  @ffi.store32(p, 0x12345678)
  let q = @ffi.cabi_realloc(p, 4, 8, 16)
  assert_eq(@ffi.load32(q), 0x12345678)
  @ffi.store64(q + 8, -1L)
  assert_eq(@ffi.load64(q + 8), -1L)
  let r = @ffi.cabi_realloc(q, 16, 2, 2)
  assert_eq(@ffi.load16_u(r), 0x5678)
  assert_eq(@ffi.cabi_realloc(r, 2, 2, 0), 0)
}

///|
test "UTF-16 and byte buffers use data pointers, not header addresses" {
  let source = @ffi.str2ptr("🚀")
  assert_eq(@ffi.load16_u(source), 0xd83d)
  assert_eq(@ffi.load16_u(source + 2), 0xde80)
  @ffi.free(source)
  let text = @ffi.malloc(4)
  @ffi.store16(text, 0xd83d)
  @ffi.store16(text + 2, 0xde80)
  assert_eq(@ffi.ptr2str(text, 2), "🚀")
  let bytes = @ffi.malloc(3)
  @ffi.store8(bytes + 2, 255)
  let buf = @ffi.ptr2bytes(bytes, 3)
  assert_eq(buf.length(), 3)
  assert_eq(buf[2], 255)
  let ptr = @ffi.bytes2ptr(buf)
  assert_eq(@ffi.load8(ptr + 2), -1)
  @ffi.free(ptr)
}

///|
test "numeric arrays use element counts and signed float conversions" {
  let p = @ffi.malloc(8)
  @ffi.storef32(p + 4, -2.75)
  let floats = @ffi.ptr2float_array(p, 2)
  assert_eq(floats.length(), 2)
  assert_eq(@ffi.f32_to_i32(floats[1]), -2)
  assert_eq(@ffi.f32_to_i64(floats[1]), -2L)
  let q = @ffi.malloc(16)
  @ffi.storef64(q + 8, 3.25)
  let doubles = @ffi.ptr2double_array(q, 2)
  assert_eq(doubles.length(), 2)
  assert_eq(doubles[1], 3.25)
}
