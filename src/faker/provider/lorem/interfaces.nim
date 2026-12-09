# interfaces はプロシージャの定義のみをまとめたモジュール。
# C言語でいうヘッダファイルのように使用する。
#
# このモジュールをincludeしたモジュールは、このモジュールに定義しているプロシー
# ジャを全て実装しないと、コンパイルが通らない。

import random
import ../../base
export base

proc word*(f: Faker): string
proc words*(f: Faker, nb = 3): seq[string]
proc sentence*(f: Faker, nbWords = 6): string
proc sentences*(f: Faker, nb = 3): seq[string]
proc paragraph*(f: Faker, nbSentences = 3): string
proc paragraphs*(f: Faker, nb = 3): seq[string]
proc text*(f: Faker, maxNbChars = 200): string
