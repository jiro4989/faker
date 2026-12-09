# interfaces はプロシージャの定義のみをまとめたモジュール。
# C言語でいうヘッダファイルのように使用する。
#
# このモジュールをincludeしたモジュールは、このモジュールに定義しているプロシー
# ジャを全て実装しないと、コンパイルが通らない。

import random
import ../../base
export base

proc ean8*(f: Faker): string
proc ean13*(f: Faker): string
proc upcA*(f: Faker): string
proc upcE*(f: Faker): string
