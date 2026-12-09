include interfaces

import ../person/person_fa_IR as personMod
import ../address/address_fa_IR as addressMod
import ../job/job_fa_IR as jobMod
import ../company/company_fa_IR as companyMod
import ../ssn/ssn_en_US as ssnMod

proc birthdateStr(f: Faker): string =
  let
    y = f.randomInt(1330, 1380)
    m = f.randomInt(1, 12)
    d = f.randomInt(1, 28)
  $y & "-" & (if m < 10: "0" & $m else: $m) & "-" & (if d < 10: "0" & $d else: $d)

proc simpleProfile*(f: Faker): SimpleProfile =
  ## Returns a simple profile with name, address, birthdate.
  runnableExamples:
    let f = newFaker("fa_IR")
    echo f.simpleProfile()
  result = SimpleProfile(
    name: personMod.name(f),
    address: addressMod.address(f),
    birthdate: f.birthdateStr()
  )

proc profile*(f: Faker): Profile =
  ## Returns a full fake profile.
  runnableExamples:
    let f = newFaker("fa_IR")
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
