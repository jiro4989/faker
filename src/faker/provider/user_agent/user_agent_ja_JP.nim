include interfaces

import user_agent_en_US as en

proc userAgent*(f: Faker): string =
  en.userAgent(f)

proc chrome*(f: Faker): string =
  en.chrome(f)

proc firefox*(f: Faker): string =
  en.firefox(f)

proc opera*(f: Faker): string =
  en.opera(f)

proc safari*(f: Faker): string =
  en.safari(f)

proc internetExplorer*(f: Faker): string =
  en.internetExplorer(f)

proc linuxPlatformToken*(f: Faker): string =
  en.linuxPlatformToken(f)

proc macPlatformToken*(f: Faker): string =
  en.macPlatformToken(f)

proc androidPlatformToken*(f: Faker): string =
  en.androidPlatformToken(f)

proc iosPlatformToken*(f: Faker): string =
  en.iosPlatformToken(f)

proc windowsPlatformToken*(f: Faker): string =
  en.windowsPlatformToken(f)

proc linuxProcessor*(f: Faker): string =
  en.linuxProcessor(f)

proc macProcessor*(f: Faker): string =
  en.macProcessor(f)
