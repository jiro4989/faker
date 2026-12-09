include interfaces

import credit_card_en_US as en

proc creditCardProvider*(f: Faker): string =
  en.creditCardProvider(f)

proc creditCardNumber*(f: Faker, provider = ""): string =
  en.creditCardNumber(f, provider)

proc creditCardExpire*(f: Faker): string =
  en.creditCardExpire(f)

proc creditCardSecurityCode*(f: Faker, provider = ""): string =
  en.creditCardSecurityCode(f, provider)
