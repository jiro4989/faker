include interfaces

import misc_en_US as en

proc boolean*(f: Faker, chanceOfGettingTrue=50): bool =
  en.boolean(f, chanceOfGettingTrue)

proc binary*(f: Faker, length = 1048576): seq[byte] =
  en.binary(f, length)

proc md5*(f: Faker): string =
  en.md5(f)

proc sha1*(f: Faker): string =
  en.sha1(f)

proc uuid4*(f: Faker): string =
  en.uuid4(f)
