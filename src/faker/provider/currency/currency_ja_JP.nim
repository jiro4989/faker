include interfaces

import currency_en_US as en

proc currency*(f: Faker): (string, string) =
  en.currency(f)

proc currencyCode*(f: Faker): string =
  en.currencyCode(f)

proc currencyName*(f: Faker): string =
  en.currencyName(f)

proc currencySymbol*(f: Faker): string =
  en.currencySymbol(f)

proc cryptocurrency*(f: Faker): (string, string) =
  en.cryptocurrency(f)

proc cryptocurrencyCode*(f: Faker): string =
  en.cryptocurrencyCode(f)

proc cryptocurrencyName*(f: Faker): string =
  en.cryptocurrencyName(f)
