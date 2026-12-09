include interfaces

from std/strformat import `&`
import strutils

const
  countryCode = "JP"

proc bankCountry*(f: Faker): string =
  countryCode

proc bban*(f: Faker): string =
  ## Japan BBAN (fake, en-style format).
  runnableExamples:
    let f = newFaker("ja_JP")
    echo f.bban()
  var r = f.rand
  result = r.formatUpperAscii("????#############")
  result = r.formatNumbers(result)

proc iban*(f: Faker): string =
  runnableExamples:
    let f = newFaker("ja_JP")
    echo f.iban()
  let bban = f.bban()
  let checkInt = 98 - (f.rand.rand(1..100) mod 97)
  let check = &"{checkInt:>02}"
  result = countryCode & check & bban

proc aba*(f: Faker): string =
  ## ABA is US-specific; numeric fallback for ja_JP.
  runnableExamples:
    let f = newFaker("ja_JP")
    echo f.aba()
  f.numerify("#########")

proc swift*(f: Faker): string =
  runnableExamples:
    let f = newFaker("ja_JP")
    echo f.swift()
  var r = f.rand
  result = r.formatUpperAscii("????") & "JP" & f.bothify("??").toUpperAscii()
  if f.rand.rand(1) == 0:
    result.add(f.bothify("???").toUpperAscii())
