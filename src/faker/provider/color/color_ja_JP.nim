include interfaces

import color_en_US as en

proc colorName*(f: Faker): string =
  en.colorName(f)

proc safeColorName*(f: Faker): string =
  en.safeColorName(f)

proc hexColor*(f: Faker): string =
  en.hexColor(f)

proc safeHexColor*(f: Faker): string =
  en.safeHexColor(f)

proc rgbColor*(f: Faker): string =
  en.rgbColor(f)

proc rgbCssColor*(f: Faker): string =
  en.rgbCssColor(f)
