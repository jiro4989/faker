## company_fa_IR is a module to generate random company names in Persian.
##
## Usage
## ------
##

runnableExamples:
  import faker/provider/company/company_fa_IR

  let fake = newFaker("fa_IR")
  echo fake.company()

from strutils import join
from sequtils import mapIt
from ../person import lastName

include interfaces

const
  formats = @[
    "شرکت $lastName $companySuffix",
    "$lastName $companySuffix",
    "گروه $lastName",
  ]

  companySuffixes = @[
    "سهامی خاص", "سهامی عام", "با مسئولیت محدود",
    "تضامنی", "نسبی", "گروه", "هلدینگ"
  ]

  bsWordLists = @[
    @["هم‌افزایی", "یکپارچه‌سازی", "بهینه‌سازی", "توسعه", "دیجیتالی‌سازی"],
    @["کسب‌وکار", "فرایندها", "سامانه‌ها", "زیرساخت", "خدمات"],
    @["نوآورانه", "پایدار", "هوشمند", "چابک", "مقیاس‌پذیر"],
  ]

  catchPhraseWordLists = @[
    @["پیشرو", "نوآور", "قابل اعتماد", "پویا", "خلاق"],
    @["راهکارهای", "خدمات", "محصولات", "سامانه‌های", "زیرساخت"],
    @["دیجیتال", "سازمانی", "یکپارچه", "هوشمند", "پایدار"],
  ]

proc companySuffix*(f: Faker): string =
  ## Returns a random company suffix in Persian.
  runnableExamples:
    let f = newFaker("fa_IR")
    echo f.companySuffix()
  f.rand.sample(companySuffixes)

proc company*(f: Faker): string =
  ## Returns a random company name in Persian.
  runnableExamples:
    let f = newFaker("fa_IR")
    echo f.company()
  let
    fmt = f.rand.sample(formats)
    companySuffix = f.companySuffix()
    lastName = f.lastName()
  fmt % @[
    "companySuffix", companySuffix,
    "lastName", lastName,
  ]

proc bs*(f: Faker): string =
  ## Returns random bs words in Persian.
  runnableExamples:
    let f = newFaker("fa_IR")
    echo f.bs()
  bsWordLists.mapIt(f.rand.sample(it)).join(" ")

proc catchPhrase*(f: Faker): string =
  ## Returns random catch phrase in Persian.
  runnableExamples:
    let f = newFaker("fa_IR")
    echo f.catchPhrase()
  catchPhraseWordLists.mapIt(f.rand.sample(it)).join(" ")
