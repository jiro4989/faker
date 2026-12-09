discard """
  exitCode: 0
"""

import std/unittest
import std/tables
import faker

suite "python":
  test "pybool":
    let f = newFaker("en_US", seed = 31)
    var seen = [false, false]
    for _ in 0..20:
      if f.pybool(): seen[1] = true
      else: seen[0] = true
    check seen[0] or seen[1]

  test "pyint range":
    let f = newFaker("en_US", seed = 31)
    for _ in 0..50:
      check 0 <= f.pyint(0, 10) and f.pyint(0, 10) <= 10

  test "pyfloat range":
    let f = newFaker("en_US", seed = 31)
    for _ in 0..50:
      let v = f.pyfloat(0.0, 5.0)
      check 0.0 <= v and v <= 5.0

  test "pystr length":
    let f = newFaker("en_US", seed = 31)
    for _ in 0..20:
      let s = f.pystr(5, 10)
      check 5 <= s.len and s.len <= 10

  test "pylist":
    let f = newFaker("en_US", seed = 31)
    check f.pylist(7).len == 7

  test "pydict":
    let f = newFaker("en_US", seed = 31)
    check f.pydict(4).len == 4
