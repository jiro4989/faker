include interfaces

import barcode_en_US as en

proc ean8*(f: Faker): string =
  en.ean8(f)

proc ean13*(f: Faker): string =
  en.ean13(f)

proc upcA*(f: Faker): string =
  en.upcA(f)

proc upcE*(f: Faker): string =
  en.upcE(f)
