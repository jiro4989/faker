discard """
  exitCode: 0
"""

import std/unittest
import std/strutils
import faker

proc abaValid(s: string): bool =
  if s.len != 9: return false
  var d: array[9, int]
  for i in 0..<9:
    if s[i] notin {'0'..'9'}: return false
    d[i] = ord(s[i]) - ord('0')
  (3*(d[0]+d[3]+d[6]) + 7*(d[1]+d[4]+d[7]) + (d[2]+d[5]+d[8])) mod 10 == 0

suite "bank gaps":
  test "aba":
    let f = newFaker("en_US", seed = 23)
    for _ in 0..30:
      check abaValid(f.aba())

  test "swift":
    let f = newFaker("en_US", seed = 23)
    for _ in 0..30:
      let s = f.swift()
      check s.len in [8, 11]
      for c in s:
        check c in {'A'..'Z', '0'..'9'}

  test "bank fa_IR":
    let f = newFaker("fa_IR", seed = 23)
    check f.bankCountry() == "IR"
    check f.bban().len == 22
    check f.iban().startsWith("IR")
    check f.iban().len == 26
