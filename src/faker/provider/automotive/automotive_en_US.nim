include interfaces

const
  # from
  # https://en.wikipedia.org/wiki/United_States_license_plate_designs_and_serial_formats#Current_standard-issue_passenger_plate_designs_and_serial_formats
  licenseFormats = @[
    # Alabama
    "#??####",
    "##??###",
    # Alaska
    "### ???",
    # American Samoa
    "####",
    # Arizona
    "???####",
    # Arkansas
    "### ???",
    "###???",
    # California
    "#???###",
    # Colarado
    "###-???",
    "???-###",
    # Conneticut
    "###-???",
    # Delaware
    "######",
    # DC
    "??-####",
    # Florda
    "??? ?##",
    "### ???",
    "?## #??",
    "### #??",
    # Georgia
    "???####",
    # Guam
    "?? ####",
    # Hawaii
    "??? ###",
    "H?? ###",
    "Z?? ###",
    "K?? ###",
    "L?? ###",
    "M?? ###",
    # Idaho
    "? ######",
    "#? #####",
    "#? ?####",
    "#? ??###",
    "#? #?#???",
    "#? ####?",
    "##? ####",
    # Illinois
    "?? #####",
    "??# ####",
    # Indiana
    "###?",
    "###??",
    "###???",
    # Iowa
    "??? ###",
    # Kansas
    "### ???",
    # Kentucky
    "### ???",
    # Louisiana
    "### ???",
    # Maine
    "#### ??",
    # Maryland
    "#??####",
    # Massachusetts
    "#??? ##",
    "#?? ###",
    "### ??#",
    "##? ?##",
    # Michigan
    "### ???",
    "#?? ?##",
    # Minnesota
    "###-???",
    # Mississippi
    "??? ###",
    # Missouri
    "??# ?#?",
    # Montana
    "#-#####?",
    "##-####?",
    # Nebraska
    "??? ###",
    "#-?####",
    "##-?###",
    "##-??##",
    # Nevada
    "##?•###",
    # New Hampshire
    "### ####",
    # New Jersey
    "?##-???",
    # New Mexico
    "###-???",
    "???-###",
    # New York
    "???-####",
    # North Carolina
    "###-????",
    # North Dakota
    "### ???",
    # Nothern Mariana Islands
    "??? ###",
    # Ohio
    "??? ####",
    # Oklahoma
    "???-###",
    # Oregon
    "### ???",
    # Pennsylvania
    "???-####",
    # Peurto Rico
    "???-###",
    # Rhode Island
    "###-###",
    # South Carolina
    "### #??",
    # South Dakota
    "#?? ###",
    "#?? ?##",
    "##? ###",
    "##? ?##",
    "##? ??#",
    # Tennessee
    "?##-##?",
    # Texas
    "???-####",
    # Utah
    "?## #??",
    "?## #??",
    # Vermont
    "??? ###",
    "##??#",
    "#??##",
    "###?#",
    "#?###",
    # US Virgin Islands
    "??? ###",
    # Virginia
    "???-####",
    # Washington
    "???####",
    "###-???",
    # West Virginia
    "#?? ###",
    "??? ###",
    # Wisconsin
    "???-####",
    "###-???",
    # Wyoming
    "#-#####",
    "#-####?",
    "##-#####",
  ]

proc licensePlate*(f: Faker): string =
  ## Returns random job.
  runnableExamples:
    let f = newFaker("en_US")
    echo f.licensePlate()

  var r = f.rand
  let format = r.sample(licenseFormats)
  result = r.formatUpperAscii(format)
  result = r.formatNumbers(result)

const
  vinChars = {'A'..'H', 'J'..'N', 'P', 'R'..'Z', '0'..'9'}
  vinWeights = [8, 7, 6, 5, 4, 3, 2, 10, 0, 9, 8, 7, 6, 5, 4, 3, 2]

proc transliterate(c: char): int =
  case c
  of 'A', 'J': 1
  of 'B', 'K', 'S': 2
  of 'C', 'L', 'T': 3
  of 'D', 'M', 'U': 4
  of 'E', 'N', 'V': 5
  of 'F', 'W': 6
  of 'G', 'P', 'X': 7
  of 'H', 'Y': 8
  of 'R', 'Z': 9
  else: ord(c) - ord('0')

proc vin*(f: Faker): string =
  ## Returns a valid VIN (17 chars, correct check digit).
  runnableExamples:
    let f = newFaker("en_US")
    echo f.vin()
  var v = newString(17)
  for i in 0..<17:
    if i == 8: v[i] = '0' # placeholder for check
    else: v[i] = f.rand.sample(vinChars)
  var s = 0
  for i in 0..<17:
    s += transliterate(v[i]) * vinWeights[i]
  let check = s mod 11
  v[8] = if check == 10: 'X' else: char(ord('0') + check)
  v
