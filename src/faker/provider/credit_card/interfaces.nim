# interfaces はプロシージャの定義のみをまとめたモジュール。
# C言語でいうヘッダファイルのように使用する。
#
# このモジュールをincludeしたモジュールは、このモジュールに定義しているプロシー
# ジャを全て実装しないと、コンパイルが通らない。

import random
import ../../base
export base

proc creditCardProvider*(f: Faker): string
proc creditCardNumber*(f: Faker, provider = ""): string
proc creditCardExpire*(f: Faker): string
proc creditCardSecurityCode*(f: Faker, provider = ""): string
