include interfaces

import date_time_en_US as en

proc date*(f: Faker): string =
  en.date(f)

proc dateTime*(f: Faker): string =
  en.dateTime(f)

proc iso8601*(f: Faker): string =
  en.iso8601(f)

proc year*(f: Faker): int =
  en.year(f)

proc month*(f: Faker): int =
  en.month(f)

proc day*(f: Faker): int =
  en.day(f)

proc hour*(f: Faker): int =
  en.hour(f)

proc minute*(f: Faker): int =
  en.minute(f)

proc timezone*(f: Faker): string =
  en.timezone(f)

proc unixTime*(f: Faker): int =
  en.unixTime(f)
