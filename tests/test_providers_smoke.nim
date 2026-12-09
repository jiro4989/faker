discard """
  exitCode: 0
"""

import std/unittest
import faker

suite "providers smoke":
  test "all locales non-empty":
    for loc in ["en_US", "ja_JP", "fa_IR"]:
      let f = newFaker(loc, seed = 100)
      check f.address().len > 0
      check f.phoneNumber().len > 0
      check f.job().len > 0
      check f.name().len > 0
      check f.company().len > 0
      check f.userAgent().len > 0
      check f.ssn().len > 0
      check f.bankCountry().len > 0
      check f.bban().len > 0
      check f.iban().len > 0
      check f.aba().len == 9
      check f.swift().len in [8, 11]
      check f.licensePlate().len > 0
      check f.vin().len == 17
      check f.fileExtension().len > 0
      check f.fileName().len > 0
      check f.mimeType().len > 0
      check f.isbn13().len > 0
      check f.isbn10().len > 0
      check f.currencyCode().len > 0
      check f.word().len > 0
      check f.sentence().len > 0
      check f.email().len > 0
      check f.userName().len > 0
      check f.colorName().len > 0
      check f.hexColor().len == 7
      check f.ean13().len == 13
      check f.creditCardNumber().len in [15, 16]
      check f.latitude() != 0.0 or f.longitude() != 0.0
      check f.pyint().int >= 0
      check f.date().len == 10
      check f.profile().name.len > 0
