include interfaces

from std/strformat import `&`

const
  providers = @["Visa", "Mastercard", "American Express", "Discover", "JCB"]

proc luhnCheckDigit(partial: string): int =
  ## Calculate Luhn check digit for partial number (without check).
  var s = 0
  let n = partial.len
  for i, ch in partial:
    var d = ord(ch) - ord('0')
    # In final number (len n+1), double when (n-i) is odd (every 2nd from right)
    if (n - i) mod 2 == 1:
      d = d * 2
      if 9 < d: d -= 9
    s += d
  (10 - s mod 10) mod 10

proc completeLuhn(f: Faker, prefix: string, length: int): string =
  var body = prefix
  while body.len < length - 1:
    body.add($f.randomDigit())
  body.add($luhnCheckDigit(body))
  body

proc cardPrefix(f: Faker, provider: string): tuple[prefix: string, length: int] =
  case provider
  of "Visa": ("4", 16)
  of "Mastercard": ("5" & $f.randomInt(1, 5), 16)
  of "American Express":
    if f.rand.sample([true, false]): ("34", 15)
    else: ("37", 15)
  of "Discover": ("6011", 16)
  of "JCB": ("35", 16)
  else: ("4", 16)

proc creditCardProvider*(f: Faker): string =
  ## Returns a random credit card provider name.
  runnableExamples:
    let f = newFaker("en_US")
    echo f.creditCardProvider()
  f.rand.sample(providers)

proc creditCardNumber*(f: Faker, provider = ""): string =
  ## Returns a valid credit card number (Luhn-valid).
  runnableExamples:
    let f = newFaker("en_US")
    echo f.creditCardNumber()
  let prov =
    if provider == "": f.creditCardProvider()
    else: provider
  let (prefix, length) = f.cardPrefix(prov)
  f.completeLuhn(prefix, length)

proc creditCardExpire*(f: Faker): string =
  ## Returns a credit card expiry as `MM/YY`.
  runnableExamples:
    let f = newFaker("en_US")
    echo f.creditCardExpire()
  let
    mm = f.randomInt(1, 12)
    yy = f.randomInt(26, 35)
  &"{mm:02}/{yy:02}"

proc creditCardSecurityCode*(f: Faker, provider = ""): string =
  ## Returns a CVV/CVC code (4 digits for Amex, else 3).
  runnableExamples:
    let f = newFaker("en_US")
    echo f.creditCardSecurityCode()
  let prov =
    if provider == "": f.creditCardProvider()
    else: provider
  if prov == "American Express":
    $f.randomInt(1000, 9999)
  else:
    $f.randomInt(100, 999)
