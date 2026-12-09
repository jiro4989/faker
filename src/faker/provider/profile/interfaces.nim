# interfaces はプロシージャの定義のみをまとめたモジュール。
# C言語でいうヘッダファイルのように使用する。
#
# このモジュールをincludeしたモジュールは、このモジュールに定義しているプロシー
# ジャを全て実装しないと、コンパイルが通らない。

import random
import ../../base
export base

type
  Profile* = object
    name*: string
    address*: string
    birthdate*: string
    job*: string
    company*: string
    ssn*: string
    email*: string
    username*: string

  SimpleProfile* = object
    name*: string
    address*: string
    birthdate*: string

proc profile*(f: Faker): Profile
proc simpleProfile*(f: Faker): SimpleProfile
