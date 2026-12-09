discard """
  exitCode: 0
"""

import std/unittest
import std/strutils
import faker

proc ean8Valid(s: string): bool =
  if s.len != 8: return false
  var sum = 0
  for i in 0..6:
    let d = ord(s[i]) - ord('0')
    if i mod 2 == 0: sum += d * 3
    else: sum += d
  let check = (10 - sum mod 10) mod 10
  check == ord(s[7]) - ord('0')

proc ean13Valid(s: string): bool =
  if s.len != 13: return false
  var sum = 0
  for i in 0..11:
    let d = ord(s[i]) - ord('0')
    if i mod 2 == 0: sum += d
    else: sum += d * 3
  let check = (10 - sum mod 10) mod 10
  check == ord(s[12]) - ord('0')

proc upcAValid(s: string): bool =
  if s.len != 12: return false
  var sum = 0
  for i in 0..10:
    let d = ord(s[i]) - ord('0')
    if i mod 2 == 0: sum += d * 3
    else: sum += d
  let check = (10 - sum mod 10) mod 10
  check == ord(s[11]) - ord('0')

suite "barcode":
  test "ean8":
    let f = newFaker("en_US", seed = 7)
    for _ in 0..50:
      let v = f.ean8()
      check v.len == 8
      check ean8Valid(v)

  test "ean13":
    let f = newFaker("en_US", seed = 7)
    for _ in 0..50:
      check ean13Valid(f.ean13())

  test "upcA":
    let f = newFaker("en_US", seed = 7)
    for _ in 0..50:
      check upcAValid(f.upcA())

  test "upcE length":
    let f = newFaker("en_US", seed = 7)
    for _ in 0..50:
      check f.upcE().len == 8
