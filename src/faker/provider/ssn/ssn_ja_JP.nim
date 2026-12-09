include interfaces

proc ssn*(f: Faker): string =
  ## Returns a random Japanese My Number (12 digits).
  runnableExamples:
    let f = newFaker("ja_JP")
    echo f.ssn()
  f.numerify("############")
