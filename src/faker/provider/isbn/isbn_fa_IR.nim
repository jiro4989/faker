include interfaces

import isbn_en_US as en

proc isbn13*(f: Faker, separator=""): string =
  en.isbn13(f, separator)

proc isbn10*(f: Faker, separator=""): string =
  en.isbn10(f, separator)
