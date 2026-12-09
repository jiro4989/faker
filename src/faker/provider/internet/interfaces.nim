# interfaces はプロシージャの定義のみをまとめたモジュール。
# C言語でいうヘッダファイルのように使用する。
#
# このモジュールをincludeしたモジュールは、このモジュールに定義しているプロシー
# ジャを全て実装しないと、コンパイルが通らない。

import random
import strutils
import strformat
import ../../base
export base

const
  safeDomainNames = @["example.org", "example.com", "example.net"]
  freeDomainNames = @["gmail.com", "yahoo.co.jp", "hotmail.com"]
  topLevelDomains = @["com", "biz", "info", "net", "org"]

proc safeDomainName*(f: Faker): string =
  f.rand.sample(safeDomainNames)

proc freeDomainName*(f: Faker): string =
  f.rand.sample(freeDomainNames)

proc topLevelDomain*(f: Faker): string =
  f.rand.sample(topLevelDomains)

proc safeEmail*(f: Faker): string
proc freeEmail*(f: Faker): string
proc email*(f: Faker): string

proc userName*(f: Faker): string =
  f.lexify("????????").toLowerAscii() & f.numerify("##")

proc password*(f: Faker, length = 10): string =
  const chars = {'a'..'z', 'A'..'Z', '0'..'9', '!', '#', '$', '%', '&', '*'}
  for _ in 0..<length:
    result.add(f.rand.sample(chars))

proc domainWord*(f: Faker): string =
  f.lexify("???????").toLowerAscii()

proc domainName*(f: Faker): string =
  f.domainWord() & "." & f.topLevelDomain()

proc url*(f: Faker): string =
  "https://" & f.domainName() & "/" & f.domainWord()

proc slug*(f: Faker): string =
  f.domainWord() & "-" & f.domainWord()

proc ipv4*(f: Faker): string =
  $f.randomInt(0, 255) & "." & $f.randomInt(0, 255) & "." &
    $f.randomInt(0, 255) & "." & $f.randomInt(0, 255)

proc ipv6*(f: Faker): string =
  var parts: seq[string]
  for _ in 0..<8:
    parts.add(&"{f.randomInt(0, 65535):x}")
  parts.join(":")

proc macAddress*(f: Faker): string =
  var parts: seq[string]
  for _ in 0..<6:
    parts.add(&"{f.randomInt(0, 255):02x}")
  parts.join(":")
