include interfaces

proc ssn*(f: Faker): string =
  ## Returns a random Iranian national code (10 digits, valid check).
  runnableExamples:
    let f = newFaker("fa_IR")
    echo f.ssn()
  var d = newSeq[int](10)
  for i in 0..<9:
    d[i] = f.randomDigit()
  var s = 0
  for i in 0..<9:
    s += d[i] * (10 - i)
  let r = s mod 11
  d[9] = if r < 2: r else: 11 - r
  for v in d: result.add($v)
