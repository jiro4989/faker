discard """
  exitCode: 0
"""

import std/unittest
import std/strutils
import faker

proc luhnValid(s: string): bool =
  var sum = 0
  let n = s.len
  for i, ch in s:
    var d = ord(ch) - ord('0')
    if (n - 1 - i) mod 2 == 1:
      d *= 2
      if 9 < d: d -= 9
    sum += d
  sum mod 10 == 0

suite "credit_card":
  test "provider":
    let f = newFaker("en_US", seed = 11)
    for _ in 0..20:
      check f.creditCardProvider() in ["Visa", "Mastercard", "American Express", "Discover", "JCB"]

  test "number luhn":
    let f = newFaker("en_US", seed = 11)
    for _ in 0..50:
      let v = f.creditCardNumber()
      check v.len in [15, 16]
      check luhnValid(v)

  test "number per provider":
    let f = newFaker("en_US", seed = 11)
    check f.creditCardNumber("Visa").startsWith("4")
    check f.creditCardNumber("Visa").len == 16
    check luhnValid(f.creditCardNumber("American Express"))
    check f.creditCardNumber("American Express").len == 15

  test "expire format":
    let f = newFaker("en_US", seed = 11)
    for _ in 0..20:
      let e = f.creditCardExpire()
      check e.len == 5
      check e[2] == '/'

  test "security code":
    let f = newFaker("en_US", seed = 11)
    check f.creditCardSecurityCode("American Express").len == 4
    check f.creditCardSecurityCode("Visa").len == 3
