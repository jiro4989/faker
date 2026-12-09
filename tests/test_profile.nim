discard """
  exitCode: 0
"""

import std/unittest
import std/strutils
import faker

suite "profile":
  test "simpleProfile":
    let f = newFaker("en_US", seed = 51)
    let s = f.simpleProfile()
    check s.name.len > 0
    check s.address.len > 0
    check s.birthdate.len == 10

  test "profile":
    let f = newFaker("en_US", seed = 51)
    let p = f.profile()
    check p.name.len > 0
    check p.address.len > 0
    check p.job.len > 0
    check p.email.contains("@")
