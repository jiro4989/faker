# interfaces はプロシージャの定義のみをまとめたモジュール。
# C言語でいうヘッダファイルのように使用する。
#
# このモジュールをincludeしたモジュールは、このモジュールに定義しているプロシー
# ジャを全て実装しないと、コンパイルが通らない。

import random
import ../../base
import ../util
export base

proc bankCountry*(f: Faker): string
proc bban*(f: Faker): string
proc iban*(f: Faker): string
proc aba*(f: Faker): string
proc swift*(f: Faker): string
