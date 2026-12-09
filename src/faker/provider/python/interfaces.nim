# interfaces はプロシージャの定義のみをまとめたモジュール。
# C言語でいうヘッダファイルのように使用する。
#
# このモジュールをincludeしたモジュールは、このモジュールに定義しているプロシー
# ジャを全て実装しないと、コンパイルが通らない。

import random
import tables
import ../../base
export base

proc pybool*(f: Faker): bool
proc pyint*(f: Faker, min = 0, max = 9999): int
proc pyfloat*(f: Faker, min = 0.0, max = 1.0): float
proc pystr*(f: Faker, minChars = 5, maxChars = 20): string
proc pylist*(f: Faker, nbElements = 10): seq[int]
proc pydict*(f: Faker, nbElements = 5): Table[string, int]
