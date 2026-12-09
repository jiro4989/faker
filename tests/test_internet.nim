discard """
  exitCode: 0
"""

import std/unittest
import std/strutils
import faker

suite "internet expanded":
  test "username/password":
    let f = newFaker("en_US", seed = 8)
    check f.userName().len > 0
    check f.password().len == 10
    check f.password(16).len == 16

  test "domain/url/slug":
    let f = newFaker("en_US", seed = 8)
    check "." in f.domainName()
    check f.url().startsWith("https://")
    check "-" in f.slug()

  test "ip/mac":
    let f = newFaker("en_US", seed = 8)
    check f.ipv4().split('.').len == 4
    check f.ipv6().split(':').len == 8
    check f.macAddress().split(':').len == 6

  test "emails still work all locales":
    for loc in ["en_US", "ja_JP", "fa_IR"]:
      let f = newFaker(loc, seed = 8)
      check "@" in f.email()
      check "@" in f.safeEmail()
      check "@" in f.freeEmail()
