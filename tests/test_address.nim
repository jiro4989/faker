discard """
  exitCode: 0
"""

import std/unittest
import std/strutils
import faker

suite "address gaps":
  test "countryCode":
    let f = newFaker("en_US", seed = 3)
    check f.countryCode("alpha-2").len == 2
    check f.countryCode("alpha-3").len == 3

  test "military":
    let f = newFaker("en_US", seed = 3)
    check f.militaryShip().len > 0
    check f.militaryState() in ["AE", "AA", "AP"]

  test "postal/zip":
    let f = newFaker("en_US", seed = 3)
    check f.postalcode().len >= 5
    check f.postalcodeInState("CA").len >= 5
    check "-" in f.postalcodePlus4()
    check f.zipcodeInState("CA").len >= 5
    check "-" in f.zipcodePlus4()
