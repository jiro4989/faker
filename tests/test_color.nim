discard """
  exitCode: 0
"""

import std/unittest
import std/strutils
import faker

suite "color":
  test "colorName":
    let f = newFaker("en_US", seed = 42)
    for _ in 0..20:
      check f.colorName().len > 0

  test "safeColorName":
    let f = newFaker("en_US", seed = 42)
    for _ in 0..20:
      check f.safeColorName().len > 0

  test "hexColor format":
    let f = newFaker("en_US", seed = 42)
    for _ in 0..20:
      let c = f.hexColor()
      check c.len == 7
      check c[0] == '#'
      for ch in c[1..^1]:
        check ch in {'0'..'9', 'A'..'F'}

  test "safeHexColor format":
    let f = newFaker("en_US", seed = 42)
    for _ in 0..20:
      let c = f.safeHexColor()
      check c.len == 7
      check c.startsWith("#")

  test "rgbColor / rgbCssColor":
    let f = newFaker("en_US", seed = 42)
    check f.rgbColor().split(',').len == 3
    check f.rgbCssColor().startsWith("rgb(")
