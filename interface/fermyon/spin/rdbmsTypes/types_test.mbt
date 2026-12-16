///|
test "SQL data type discriminants match WIT, including the final fallback" {
  let types : Array[@rdbmsTypes.DbDataType] = [
    BOOLEAN,
    INT8,
    INT16,
    INT32,
    INT64,
    UINT8,
    UINT16,
    UINT32,
    UINT64,
    FLOATING32,
    FLOATING64,
    STR,
    BINARY,
    OTHER,
  ]
  for tag, data_type in types {
    assert_eq(data_type.ordinal(), tag)
    assert_true(@rdbmsTypes.DbDataType::from(tag) == data_type)
  }
}
