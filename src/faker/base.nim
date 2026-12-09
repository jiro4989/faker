import std/os
import std/random
import std/strutils
import std/times

export random

type
  Faker* = ref object
    locale*: string
    rand*: Rand

  Profile* = object
    name*: string
    address*: string
    birthdate*: string
    job*: string
    company*: string
    ssn*: string
    email*: string
    username*: string

  SimpleProfile* = object
    name*: string
    address*: string
    birthdate*: string

const
  asciiLetters* = {'a'..'z', 'A'..'Z'}
  asciiLowercase* = {'a'..'z'}
  asciiUppercase* = {'A'..'Z'}

proc randomInt*(f: Faker, min = 0, max = 9999): int =
  ## Returns a random integer between min and max.
  runnableExamples:
    let f = newFaker()
    echo f.randomInt(0, 100)
  f.rand.rand(min..max)

proc randomDigit*(f: Faker): int =
  ## Returns a random digit 0..9.
  runnableExamples:
    let f = newFaker()
    echo f.randomDigit()
  f.rand.rand(0..9)

proc randomDigitNotNull*(f: Faker): int =
  ## Returns a random digit 1..9.
  runnableExamples:
    let f = newFaker()
    echo f.randomDigitNotNull()
  f.rand.rand(1..9)

proc randomLetter*(f: Faker): char =
  ## Returns a random ascii letter.
  runnableExamples:
    let f = newFaker()
    echo f.randomLetter()
  f.rand.sample(asciiLetters)

proc randomLowercaseLetter*(f: Faker): char =
  ## Returns a random lowercase ascii letter.
  runnableExamples:
    let f = newFaker()
    echo f.randomLowercaseLetter()
  f.rand.sample(asciiLowercase)

proc randomUppercaseLetter*(f: Faker): char =
  ## Returns a random uppercase ascii letter.
  runnableExamples:
    let f = newFaker()
    echo f.randomUppercaseLetter()
  f.rand.sample(asciiUppercase)

proc randomElement*[T](f: Faker, arr: openArray[T]): T =
  ## Returns a random element from an array/seq.
  runnableExamples:
    let f = newFaker()
    echo f.randomElement([1, 2, 3])
  f.rand.sample(arr)

proc numerify*(f: Faker, text: string): string =
  ## Replace `#` with random digit and `%` with random non-zero digit.
  runnableExamples:
    let f = newFaker()
    echo f.numerify("###-%")
  for ch in text:
    case ch
    of '#': result.add($f.randomDigit())
    of '%': result.add($f.randomDigitNotNull())
    else: result.add(ch)

proc lexify*(f: Faker, text: string): string =
  ## Replace `?` with random ascii letter.
  runnableExamples:
    let f = newFaker()
    echo f.lexify("???")
  for ch in text:
    if ch == '?': result.add(f.randomLetter())
    else: result.add(ch)

proc bothify*(f: Faker, text: string): string =
  ## Replace `#`/`%` and `?` in one pass (numerify + lexify).
  runnableExamples:
    let f = newFaker()
    echo f.bothify("##??")
  f.lexify(f.numerify(text))

proc newFaker*(locale = "", seed = 0): Faker =
  new result
  # seed値で乱数を初期化。seedが0以下なら現在時刻をseed値とする
  result.rand =
    if 0 < seed: initRand(seed)
    else:
      let now = times.getTime()
      initRand(convert(Seconds, Nanoseconds, now.toUnix) + now.nanosecond)
  # 言語をセット
  if locale != "":
    result.locale = locale
  else:
    result.locale = getEnv("LANG", "en_US.UTF-8").split(".")[0]
    if result.locale == "":
      result.locale = "en_US"

