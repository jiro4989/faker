include interfaces

import python_en_US as en

proc pybool*(f: Faker): bool =
  en.pybool(f)

proc pyint*(f: Faker, min = 0, max = 9999): int =
  en.pyint(f, min, max)

proc pyfloat*(f: Faker, min = 0.0, max = 1.0): float =
  en.pyfloat(f, min, max)

proc pystr*(f: Faker, minChars = 5, maxChars = 20): string =
  en.pystr(f, minChars, maxChars)

proc pylist*(f: Faker, nbElements = 10): seq[int] =
  en.pylist(f, nbElements)

proc pydict*(f: Faker, nbElements = 5): Table[string, int] =
  en.pydict(f, nbElements)
