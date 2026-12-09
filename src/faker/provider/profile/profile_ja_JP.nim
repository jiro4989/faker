include interfaces

import ../person/person_ja_JP as personMod
import ../address/address_ja_JP as addressMod
import ../job/job_ja_JP as jobMod
import ../company/company_ja_JP as companyMod
import ../ssn/ssn_en_US as ssnMod

proc birthdateStr(f: Faker): string =
  let
    y = f.randomInt(1960, 2005)
    m = f.randomInt(1, 12)
    d = f.randomInt(1, 28)
  $y & "-" & (if m < 10: "0" & $m else: $m) & "-" & (if d < 10: "0" & $d else: $d)

proc simpleProfile*(f: Faker): SimpleProfile =
  ## Returns a simple profile with name, address, birthdate.
  runnableExamples:
    let f = newFaker("ja_JP")
    echo f.simpleProfile()
  result = SimpleProfile(
    name: personMod.name(f),
    address: addressMod.address(f),
    birthdate: f.birthdateStr()
  )

proc profile*(f: Faker): Profile =
  ## Returns a full fake profile.
  runnableExamples:
    let f = newFaker("ja_JP")
    echo f.profile()
  let name = personMod.name(f)
  result = Profile(
    name: name,
    address: addressMod.address(f),
    birthdate: f.birthdateStr(),
    job: jobMod.job(f),
    company: companyMod.company(f),
    ssn: ssnMod.ssn(f),
    email: f.lexify("????") & f.numerify("###") & "@example.com",
    username: f.lexify("????????")
  )
