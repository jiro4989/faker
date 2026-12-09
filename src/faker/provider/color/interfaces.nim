# interfaces はプロシージャの定義のみをまとめたモジュール。
# C言語でいうヘッダファイルのように使用する。
#
# このモジュールをincludeしたモジュールは、このモジュールに定義しているプロシー
# ジャを全て実装しないと、コンパイルが通らない。

import random
import ../../base
export base

proc colorName*(f: Faker): string
proc safeColorName*(f: Faker): string
proc hexColor*(f: Faker): string
proc safeHexColor*(f: Faker): string
proc rgbColor*(f: Faker): string
proc rgbCssColor*(f: Faker): string
