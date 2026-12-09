import os

import ../../faker

const
  usage = """faker generates fake data for you.

Usage:
    faker <subcommand>
    faker -h | --help

Examples:
    $ faker address
    $ LANG=en_US.UTF-8 faker name
    $ LANG=ja_JP.UTF-8 faker name
    $ LANG=fa_IR.UTF-8 faker name

Avairable subcommand:
    address
    phone_number, phoneNumber
    job
    name
    user_agent, userAgent
    ssn
    color, colorName, hexColor
    barcode, ean13, ean8, upcA
    credit_card, creditCardNumber
    geo, latitude, longitude
    python, pyint, pystr
    profile, simpleProfile
    date, date_time, dateTime
    lorem, word, sentence, paragraph
    internet, email, userName, ipv4

Avairable locale:
    en_US
    ja_JP
    fa_IR

Options:
    -h, --help    Show usage and exit.
"""

proc main(args: seq[string]): int =
  if args.len < 1:
    stderr.writeLine usage
    return 1

  # TODO: generates with nimble task
  let subcmd = args[0]
  let fake = newFaker()
  case subcmd
  of "address": echo fake.address()
  of "phoneNumber": echo fake.phoneNumber()
  of "phone_number": echo fake.phoneNumber()
  of "job": echo fake.job()
  of "name": echo fake.name()
  of "user_agent", "userAgent": echo fake.userAgent()
  of "ssn": echo fake.ssn()
  of "color", "colorName": echo fake.colorName()
  of "hexColor": echo fake.hexColor()
  of "barcode", "ean13": echo fake.ean13()
  of "ean8": echo fake.ean8()
  of "upcA": echo fake.upcA()
  of "credit_card", "creditCardNumber": echo fake.creditCardNumber()
  of "geo", "latitude": echo fake.latitude()
  of "longitude": echo fake.longitude()
  of "python", "pyint": echo fake.pyint()
  of "pystr": echo fake.pystr()
  of "profile": echo fake.profile()
  of "simpleProfile": echo fake.simpleProfile()
  of "date", "date_time": echo fake.date()
  of "dateTime": echo fake.dateTime()
  of "lorem", "word": echo fake.word()
  of "sentence": echo fake.sentence()
  of "paragraph": echo fake.paragraph()
  of "internet", "email": echo fake.email()
  of "userName": echo fake.userName()
  of "ipv4": echo fake.ipv4()
  of "-h", "--help": echo usage
  else:
    stderr.writeLine subcmd & " is not supported."
    stderr.writeLine "See 'faker -h'."
    return 1

when isMainModule:
  let args = commandLineParams()
  quit main(args)
