# interfaces はプロシージャの定義のみをまとめたモジュール。
# C言語でいうヘッダファイルのように使用する。
#
# このモジュールをincludeしたモジュールは、このモジュールに定義しているプロシー
# ジャを全て実装しないと、コンパイルが通らない。

import random
import ../../base
export base

proc latitude*(f: Faker): float
proc longitude*(f: Faker): float
proc latlng*(f: Faker): tuple[lat: float, lng: float]
proc coordinate*(f: Faker): tuple[lat: float, lng: float]
