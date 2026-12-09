include interfaces

proc pybool*(f: Faker): bool =
  ## Returns a random boolean.
  runnableExamples:
    let f = newFaker("en_US")
    echo f.pybool()
  f.rand.sample([true, false])

proc pyint*(f: Faker, min = 0, max = 9999): int =
  ## Returns a random int in range.
  runnableExamples:
    let f = newFaker("en_US")
    echo f.pyint()
  f.randomInt(min, max)

proc pyfloat*(f: Faker, min = 0.0, max = 1.0): float =
  ## Returns a random float in range.
  runnableExamples:
    let f = newFaker("en_US")
    echo f.pyfloat()
  f.rand.rand(min..max)

proc pystr*(f: Faker, minChars = 5, maxChars = 20): string =
  ## Returns a random string of ascii letters.
  runnableExamples:
    let f = newFaker("en_US")
    echo f.pystr()
  let n = f.randomInt(minChars, maxChars)
  for _ in 0..<n:
    result.add(f.randomLetter())

proc pylist*(f: Faker, nbElements = 10): seq[int] =
  ## Returns a list of random ints.
  runnableExamples:
    let f = newFaker("en_US")
    echo f.pylist()
  for _ in 0..<nbElements:
    result.add(f.pyint())

proc pydict*(f: Faker, nbElements = 5): Table[string, int] =
  ## Returns a Table of random string->int pairs.
  runnableExamples:
    let f = newFaker("en_US")
    echo f.pydict()
  for _ in 0..<nbElements:
    result[f.pystr(4, 8)] = f.pyint()
