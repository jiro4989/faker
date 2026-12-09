import std/unittest
import faker

proc melliValid(s: string): bool =
  if s.len != 10: return false
  var d = newSeq[int](10)
  for i in 0..<10:
    if s[i] notin {'0'..'9'}: return false
    d[i] = ord(s[i]) - ord('0')
  var sum = 0
  for i in 0..<9:
    sum += d[i] * (10 - i)
  let r = sum mod 11
  let check = if r < 2: r else: 11 - r
  d[9] == check

test "SSN fa_IR":
  block:
    let fake = newFaker("fa_IR", seed = 9)
    for _ in 0..30:
      check melliValid(fake.ssn())
