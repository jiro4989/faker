include interfaces

import date_time_en_US as en
from std/strformat import `&`

proc pad2(v: int): string =
  if v < 10: "0" & $v
  else: $v

proc date*(f: Faker): string =
  ## Jalali date for fa_IR (uses fa year).
  &"{f.year()}-{f.month().pad2()}-{f.day().pad2()}"

proc dateTime*(f: Faker): string =
  &"{f.year()}-{f.month().pad2()}-{f.day().pad2()} {f.hour().pad2()}:{f.minute().pad2()}:{f.randomInt(0,59).pad2()}"

proc iso8601*(f: Faker): string =
  &"{f.year()}-{f.month().pad2()}-{f.day().pad2()}T{f.hour().pad2()}:{f.minute().pad2()}:{f.randomInt(0,59).pad2()}Z"

proc year*(f: Faker): int =
  ## Jalali year for fa_IR.
  f.randomInt(1350, 1405)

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
