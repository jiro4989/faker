discard """
  exitCode: 0
"""

import std/unittest
import faker

suite "base helpers":
  test "randomInt in range":
    let f = newFaker("en_US", seed = 1234)
    for _ in 0..100:
      let v = f.randomInt(0, 10)
      check 0 <= v and v <= 10

  test "randomDigit":
    let f = newFaker("en_US", seed = 1234)
    for _ in 0..100:
      check 0 <= f.randomDigit() and f.randomDigit() <= 9

  test "randomDigitNotNull":
    let f = newFaker("en_US", seed = 1234)
    for _ in 0..100:
      check 1 <= f.randomDigitNotNull() and f.randomDigitNotNull() <= 9

  test "randomElement":
    let f = newFaker("en_US", seed = 1234)
    check f.randomElement([1, 2, 3]) in [1, 2, 3]
    check f.randomElement(["a", "b"]) in ["a", "b"]

  test "numerify":
    let f = newFaker("en_US", seed = 1234)
    let s = f.numerify("###-%")
    check s.len == 5
    check s[3] == '-'
    for c in s[0..2]:
      check c in {'0'..'9'}
    check s[4] in {'1'..'9'}

  test "lexify":
    let f = newFaker("en_US", seed = 1234)
    check f.lexify("???").len == 3
    for c in f.lexify("???"):
      check c in {'a'..'z', 'A'..'Z'}

  test "bothify":
    let f = newFaker("en_US", seed = 1234)
    let s = f.bothify("##??")
    check s.len == 4
    check s[0] in {'0'..'9'}
    check s[2] in {'a'..'z', 'A'..'Z'}
