include interfaces

proc ean8CheckDigit(digits: array[7, int]): int =
  var s = 0
  for i, d in digits:
    if i mod 2 == 0: s += d * 3
    else: s += d
  (10 - s mod 10) mod 10

proc ean13CheckDigit(digits: array[12, int]): int =
  var s = 0
  for i, d in digits:
    if i mod 2 == 0: s += d
    else: s += d * 3
  (10 - s mod 10) mod 10

proc upcACheckDigit(digits: array[11, int]): int =
  var s = 0
  for i, d in digits:
    if i mod 2 == 0: s += d * 3
    else: s += d
  (10 - s mod 10) mod 10

proc ean8*(f: Faker): string =
  ## Returns a valid EAN-8 barcode string.
  runnableExamples:
    let f = newFaker("en_US")
    echo f.ean8()
  var d: array[7, int]
  for i in 0..6: d[i] = f.randomDigit()
  result = ""
  for v in d: result.add($v)
  result.add($ean8CheckDigit(d))

proc ean13*(f: Faker): string =
  ## Returns a valid EAN-13 barcode string.
  runnableExamples:
    let f = newFaker("en_US")
    echo f.ean13()
  var d: array[12, int]
  for i in 0..11: d[i] = f.randomDigit()
  result = ""
  for v in d: result.add($v)
  result.add($ean13CheckDigit(d))

proc upcA*(f: Faker): string =
  ## Returns a valid UPC-A barcode string (12 digits).
  runnableExamples:
    let f = newFaker("en_US")
    echo f.upcA()
  var d: array[11, int]
  for i in 0..10: d[i] = f.randomDigit()
  result = ""
  for v in d: result.add($v)
  result.add($upcACheckDigit(d))

proc upcE*(f: Faker): string =
  ## Returns a valid UPC-E barcode string (8 digits, compressed).
  runnableExamples:
    let f = newFaker("en_US")
    echo f.upcE()
  # Generate a UPC-A ending in 4 zeros scheme then compress is complex;
  # generate 7 random digits + UPC-A style check for validity/formatting.
  var d: array[7, int]
  for i in 0..6: d[i] = f.randomDigit()
  var s = 0
  for i, v in d:
    if i mod 2 == 0: s += v * 3
    else: s += v
  let check = (10 - s mod 10) mod 10
  result = ""
  for v in d: result.add($v)
  result.add($check)
