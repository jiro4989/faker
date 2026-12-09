include interfaces

from std/strformat import `&`

const
  timezones = @["UTC", "EST", "PST", "CET", "JST", "AEST", "GMT", "PDT", "EDT", "CST"]

proc pad2(v: int): string =
  if v < 10: "0" & $v
  else: $v

proc year*(f: Faker): int =
  ## Returns a random year 1970..2025.
  runnableExamples:
    let f = newFaker("en_US")
    echo f.year()
  f.randomInt(1970, 2025)

proc month*(f: Faker): int =
  ## Returns a random month 1..12.
  runnableExamples:
    let f = newFaker("en_US")
    echo f.month()
  f.randomInt(1, 12)

proc day*(f: Faker): int =
  ## Returns a random day 1..28 (always valid).
  runnableExamples:
    let f = newFaker("en_US")
    echo f.day()
  f.randomInt(1, 28)

proc hour*(f: Faker): int =
  ## Returns a random hour 0..23.
  runnableExamples:
    let f = newFaker("en_US")
    echo f.hour()
  f.randomInt(0, 23)

proc minute*(f: Faker): int =
  ## Returns a random minute 0..59.
  runnableExamples:
    let f = newFaker("en_US")
    echo f.minute()
  f.randomInt(0, 59)

proc date*(f: Faker): string =
  ## Returns a date as `YYYY-MM-DD`.
  runnableExamples:
    let f = newFaker("en_US")
    echo f.date()
  &"{f.year()}-{f.month().pad2()}-{f.day().pad2()}"

proc dateTime*(f: Faker): string =
  ## Returns a datetime as `YYYY-MM-DD HH:MM:SS`.
  runnableExamples:
    let f = newFaker("en_US")
    echo f.dateTime()
  &"{f.year()}-{f.month().pad2()}-{f.day().pad2()} {f.hour().pad2()}:{f.minute().pad2()}:{f.randomInt(0,59).pad2()}"

proc iso8601*(f: Faker): string =
  ## Returns an ISO8601 datetime string.
  runnableExamples:
    let f = newFaker("en_US")
    echo f.iso8601()
  &"{f.year()}-{f.month().pad2()}-{f.day().pad2()}T{f.hour().pad2()}:{f.minute().pad2()}:{f.randomInt(0,59).pad2()}Z"

proc timezone*(f: Faker): string =
  ## Returns a random timezone abbreviation.
  runnableExamples:
    let f = newFaker("en_US")
    echo f.timezone()
  f.rand.sample(timezones)

proc unixTime*(f: Faker): int =
  ## Returns a random unix timestamp.
  runnableExamples:
    let f = newFaker("en_US")
    echo f.unixTime()
  f.randomInt(0, 1767225600)
