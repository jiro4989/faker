discard """
  exitCode: 0
"""

import std/unittest
import std/strutils
import faker

suite "lorem":
  test "word/words":
    let f = newFaker("en_US", seed = 5)
    check f.word().len > 0
    check f.words(5).len == 5

  test "sentence":
    let f = newFaker("en_US", seed = 5)
    let s = f.sentence()
    check s.endsWith(".")
    check s.split(' ').len >= 3

  test "paragraph/text":
    let f = newFaker("en_US", seed = 5)
    check f.paragraph().len > 0
    check f.paragraphs(2).len == 2
    let t = f.text(100)
    check 0 < t.len and t.len <= 100

  test "locales":
    for loc in ["en_US", "ja_JP", "fa_IR"]:
      let f = newFaker(loc, seed = 5)
      check f.word().len > 0
      check f.sentence().len > 0
      check f.paragraph().len > 0
