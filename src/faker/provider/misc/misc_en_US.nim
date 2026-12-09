include interfaces

proc boolean*(f: Faker, chanceOfGettingTrue = 50): bool =
  result = f.rand.rand(100) <= chanceOfGettingTrue

proc binary*(f: Faker, length = 1048576): seq[byte] =
  result = newSeq[byte](length)
  for i in 0..<length:
    result[i] = f.rand.sample(byteSeq)

proc md5*(f: Faker): string =
  var s: string
  for b in f.binary(256):
    s.add(b.char)
  result = s.getMD5()

proc sha1*(f: Faker): string =
  var s: string
  for b in f.binary(256):
    s.add(b.char)
  result = $s.secureHash()

from strformat import `&`

proc uuid4*(f: Faker): string =
  ## Returns a random UUID v4 string.
  runnableExamples:
    let f = newFaker("en_US")
    echo f.uuid4()
  proc hex(n: int): string =
    const digits = "0123456789abcdef"
    for _ in 0..<n:
      result.add(digits[f.randomInt(0, 15)])
  &"{hex(8)}-{hex(4)}-4{hex(3)}-{(f.rand.sample(['8','9','a','b']))}{hex(3)}-{hex(12)}"
