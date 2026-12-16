///|
test "QoS discriminants match the WIT declaration order" {
  let levels : Array[@mqtt.Qos] = [AT_MOST_ONCE, AT_LEAST_ONCE, EXACTLY_ONCE]
  for tag, level in levels {
    assert_eq(level.ordinal(), tag)
    assert_true(@mqtt.Qos::from(tag) == level)
  }
}
