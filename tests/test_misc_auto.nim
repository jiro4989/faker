discard """
  exitCode: 0
"""

import std/unittest
import std/strutils
import faker

proc vinValid(s: string): bool =
  if s.len != 17: return false
  const weights = [8,7,6,5,4,3,2,10,0,9,8,7,6,5,4,3,2]
  proc tr(c: char): int =
    case c
    of 'A','J': 1
    of 'B','K','S': 2
    of 'C','L','T': 3
    of 'D','M','U': 4
    of 'E','N','V': 5
    of 'F','W': 6
    of 'G','P','X': 7
    of 'H','Y': 8
    of 'R','Z': 9
    else: ord(c)-ord('0')
  var sum = 0
  for i in 0..<17:
    if s[i] in {'I','O','Q'}: return false
    sum += tr(s[i]) * weights[i]
  let check = sum mod 11
  let expected = if check == 10: 'X' else: char(ord('0')+check)
  s[8] == expected

suite "misc/auto gaps":
  test "uuid4 format":
    let f = newFaker("en_US", seed = 17)
    for _ in 0..20:
      let u = f.uuid4()
      check u.len == 36
      check u[8] == '-' and u[13] == '-' and u[18] == '-' and u[23] == '-'
      check u[14] == '4'

  test "vin":
    let f = newFaker("en_US", seed = 17)
    for _ in 0..30:
      check vinValid(f.vin())
