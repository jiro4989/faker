include interfaces

from std/strformat import `&`
import strutils

const
  countryCode = "IR"

proc bankCountry*(f: Faker): string =
  countryCode

proc bban*(f: Faker): string =
  ## Iran BBAN: 22 digits.
  runnableExamples:
    let f = newFaker("fa_IR")
    echo f.bban()
  f.numerify("######################")

proc iban*(f: Faker): string =
  ## Iran IBAN: IR + 2 check + 22 BBAN (check faked like en_US).
  runnableExamples:
    let f = newFaker("fa_IR")
    echo f.iban()
  let bban = f.bban()
  let checkInt = 98 - (f.rand.rand(1..100) mod 97)
  let check = &"{checkInt:>02}"
  result = countryCode & check & bban

proc aba*(f: Faker): string =
  ## ABA is US-specific; fallback to numeric 9-digit for fa_IR.
  runnableExamples:
    let f = newFaker("fa_IR")
    echo f.aba()
  f.numerify("#########")

proc swift*(f: Faker): string =
  ## Returns a SWIFT/BIC code.
  runnableExamples:
    let f = newFaker("fa_IR")
    echo f.swift()
  var r = f.rand
  result = r.formatUpperAscii("????") & "IR" & f.bothify("??").toUpperAscii()
  if f.rand.rand(1) == 0:
    result.add(f.bothify("???").toUpperAscii())
