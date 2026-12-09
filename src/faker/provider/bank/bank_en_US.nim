include interfaces

from std/strformat import `&`
import strutils

const
  countryCode = "GB"
  bbanFormat = "????#############"

proc bankCountry*(f: Faker): string =
  countryCode

proc bban*(f: Faker): string =
  var r = f.rand
  result = r.formatUpperAscii(bbanFormat)
  result = r.formatNumbers(result)

proc iban*(f: Faker): string =
  let bban = f.bban()
  let checkInt = 98 - (f.rand.rand(1..100) mod 97)
  let check = &"{checkInt:>02}"
  result = countryCode & check & bban

proc aba*(f: Faker): string =
  ## Returns a valid ABA routing number (9 digits).
  runnableExamples:
    let f = newFaker("en_US")
    echo f.aba()
  var d = newSeq[int](9)
  for i in 0..<8:
    d[i] = f.randomDigit()
  let s = 3*(d[0]+d[3]+d[6]) + 7*(d[1]+d[4]+d[7]) + (d[2]+d[5])
  d[8] = (10 - s mod 10) mod 10
  for v in d: result.add($v)

proc swift*(f: Faker): string =
  ## Returns a SWIFT/BIC code (8 or 11 chars).
  runnableExamples:
    let f = newFaker("en_US")
    echo f.swift()
  var r = f.rand
  result = r.formatUpperAscii("????") & r.formatUpperAscii("??") & f.bothify("??").toUpperAscii()
  if f.rand.rand(1) == 0:
    result.add(f.bothify("???").toUpperAscii())
