# interfaces はプロシージャの定義のみをまとめたモジュール。
# C言語でいうヘッダファイルのように使用する。
#
# このモジュールをincludeしたモジュールは、このモジュールに定義しているプロシー
# ジャを全て実装しないと、コンパイルが通らない。

import random
import ../../base
export base

proc date*(f: Faker): string
proc dateTime*(f: Faker): string
proc iso8601*(f: Faker): string
proc year*(f: Faker): int
proc month*(f: Faker): int
proc day*(f: Faker): int
proc hour*(f: Faker): int
proc minute*(f: Faker): int
proc timezone*(f: Faker): string
proc unixTime*(f: Faker): int
