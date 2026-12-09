discard """
  exitCode: 0
"""

import std/unittest
import std/strutils
import faker

suite "date_time":
  test "date format":
    let f = newFaker("en_US", seed = 99)
    for _ in 0..20:
      let d = f.date()
      check d.len == 10
      check d[4] == '-' and d[7] == '-'

  test "dateTime format":
    let f = newFaker("en_US", seed = 99)
    check f.dateTime().len == 19
    check " " in f.dateTime()

  test "iso8601 format":
    let f = newFaker("en_US", seed = 99)
    let v = f.iso8601()
    check v.endsWith("Z")
    check "T" in v

  test "ranges":
    let f = newFaker("en_US", seed = 99)
    for _ in 0..50:
      check 1970 <= f.year() and f.year() <= 2025
      check 1 <= f.month() and f.month() <= 12
      check 1 <= f.day() and f.day() <= 28
      check 0 <= f.hour() and f.hour() <= 23
      check 0 <= f.minute() and f.minute() <= 59
      check f.timezone().len > 0
      check 0 <= f.unixTime()
