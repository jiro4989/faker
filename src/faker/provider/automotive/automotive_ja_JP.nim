include interfaces

import automotive_en_US as en

proc licensePlate*(f: Faker): string =
  en.licensePlate(f)

proc vin*(f: Faker): string =
  en.vin(f)
