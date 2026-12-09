# Roadmap

Comparison against [faker-js/faker](https://github.com/faker-js/faker) (`src/modules`, 28 modules).
Nim status as of `feat/fill-todos` — 22 providers, 20/20 `clue test` green.

## faker-js → Nim mapping

| faker-js       | Nim                  | Status                                                      |
|----------------|----------------------|-------------------------------------------------------------|
| airline        | —                    | Missing — new provider                                      |
| animal         | —                    | Missing — new provider                                      |
| book           | `isbn`               | Partial — only isbn13/10; need title/author/genre/publisher |
| color          | `color`              | Done (name/safe/hex/rgb) — minor: hsl/cmyk/lab optional     |
| commerce       | —                    | Missing — new provider (product/department/price)           |
| company        | `company`            | Done (en/ja/fa)                                             |
| database       | —                    | Missing — new provider (column/type/collation/engine)       |
| datatype       | `python`             | Partial — pybool/pyint/pyfloat/pystr/pylist/pydict; expand or rename |
| date           | `date_time`          | Partial — date/dateTime/iso8601/y/m/d/h/m/tz/unix; need past/future/birthdate/recent/soon/weekday |
| finance        | `bank`+`credit_card`+`currency` | Partial — need account/pin/transaction/bitcoin/ethereum/luhn-full |
| food           | —                    | Missing — new provider                                      |
| git            | —                    | Missing — new provider (branch/commit/message/author)       |
| hacker         | —                    | Missing — new provider (abbrev/phrase/verb/noun)            |
| helpers        | `base`               | Partial — randomInt/Digit/Letter/Element/numerify/lexify/bothify; need `fake` template + `multiple` |
| image          | —                    | Missing — new provider (avatar/url/dimensions/dataUri)      |
| internet       | `internet`           | Done expanded (user/pass/domain/url/ip/mac)                 |
| location       | `address`+`geo`      | Done (address en/ja/fa, geo lat/lng) — consider alias docs  |
| lorem          | `lorem`              | Done (words/sentence/paragraph/text ×3)                     |
| medical        | —                    | Missing — new provider                                      |
| music          | —                    | Missing — new provider (genre/song/artist)                  |
| number         | `base`+`python`      | Partial — need dedicated `number` (int/float/binary/octal/hex/big) |
| person         | `person`+`job`       | Done — minor: add sex/gender/bio/jobTitle alias             |
| phone          | `phone_number`       | Done (en/ja/fa)                                             |
| science        | —                    | Missing — new provider (element/unit)                       |
| string         | `misc`(uuid4)+`base` | Partial — need `string` provider (uuid/nanoid/alpha/alnum/numeric/sample) |
| system         | `file`               | Partial — fileExt/fileName/filePath/mime/unix; need directoryPath/cron/semver |
| vehicle        | `automotive`         | Partial — licensePlate/vin; need manufacturer/model/type/fuel |
| word           | `lorem`(word)        | Partial — need `word` (adjective/adverb/noun/verb) or expand lorem |

## Phase 1 — Consolidate (no new data, low risk)

- [ ] `string` provider: move `uuid4` here (keep `misc.uuid4` alias), add `nanoid`, `alpha`, `alphanumeric`, `numeric`, `sample`. Reuse `base` rand. Seeded tests (length/charset).
- [ ] `number` provider: `int`, `float`, `binary`, `octal`, `hex`, `bigInt` (string). Thin wrapper over `base` + `f.rand`. Tests for ranges/formats.
- [ ] `helpers`: add `fake` mustache template (`{{person.lastName}}`) + `multiple(fn, count)`. Tests with fixed seed.
- [ ] `date_time`: add `past`, `future`, `birthdate`, `recent`, `soon`, `weekday`, `monthName`. String-based (no `times.DateTime` in public API to keep generator simple). Tests for formats/ranges.
- [ ] `finance` gap-fill: `accountNumber`, `pin`, `transactionId`, `bitcoinAddress`, `ethereumAddress` (format-only, valid charset/length, not real checksums except Luhn where applicable). Tests.

## Phase 2 — Easy data-list providers

Each: `interfaces.nim` + `<mod>_en_US.nim` (+ ja/fa wrappers or real lists where trivial) + `nimble tool && ./tools/generator` + `tests/test_<mod>.nim`. Follow `color`/`barcode` pattern.
- [ ] `animal`: dog/cat/bird/fish/insect (type, breed, name). en-only data OK.
- [ ] `food`: dish/ingredient/fruit/vegetable/spice. en-only OK.
- [ ] `music`: genre/song/artist/instrument. en-only OK.
- [ ] `hacker`: abbreviation/verb/noun/phrase. en-only OK (port word lists).
- [ ] `commerce`: department/productName/productAdjective/price/sku. Price as string `"12.99"`.
- [ ] `book` expansion: keep `isbn`; add `title/author/genre/publisher` (en lists; ja/fa wrappers).

## Phase 3 — Technical providers

- [ ] `git`: branch (`main`/`feat-*`), commitSha (40 hex), commitMessage, author. Tests (length/charset).
- [ ] `database`: column/type/collation/engine. Static lists, trivial tests.
- [ ] `image`: avatarUrl (dicebear-style format), imageUrl(width,height), dataUri (short). No network. Tests (prefix/format).
- [ ] `airline`: airportCode (3 upper), airline, flightNumber, seat (`12A`). Tests.
- [ ] `science`: chemicalElement (name/symbol), unit (name/abbr). Static tables.
- [ ] `medical`: condition/procedure/specialty (short curated lists, disclaimers as fake data).
- [ ] `vehicle` expansion: manufacturer/model/type/fuel/color (reuse `color`), keep `licensePlate`/`vin`.
- [ ] `system` expansion (`file` provider): directoryPath, semver, cron, fileExt already done. Tests.

## Phase 4 — Locale depth (ja_JP / fa_IR)

Rule: universal data → en + ja/fa delegating wrappers (already the pattern for 12 providers). Locale-sensitive → real lists.
- [ ] `commerce`/`food`/`animal`/`music`/`book`: ja/fa wrappers first; real lists only on demand.
- [ ] `date_time` fa: already Jalali years; extend `monthName`/`weekday` fa names if Phase 1 adds them.
- [ ] `bank`/`ssn`: done (fa IR/Melli, ja JP/MyNumber). No action.
- [ ] `person` extras (sex/bio): add en + ja/fa wrappers together, no staggered gaps.

## Phase 5 — Docs / CLI / CI

- [ ] CLI: generated subcommand list (remove hand-maintained `case`; add `--locale`, `--seed`, `--count`). Keep back-compat for existing 25+ spellings.
- [ ] README: provider table with per-locale coverage (en/ja/fa or universal), 3 quick examples per new provider.
- [ ] Tests: keep `clue test` green; each new provider gets `tests/test_<mod>.nim` with seeded assertions (format/length/checksum, never exact random values except with fixed seed).
- [ ] Docs: `nimble docs` clean; deprecate `misc.md5/sha1` stdlib imports in favor of `checksums` (currently warnings).

## Conventions (must follow)

- New provider: `src/faker/provider/<mod>/interfaces.nim` + `<mod>_en_US.nim` (+ ja/fa) → `clue task tool && ./tools/generator` → `tests/test_<mod>.nim`.
- Generator limitation: public return types must not need new imports except `tables` (already handled). Prefer `string`/`int`/`float`/`seq`/`Table`. Custom objects go in `base.nim` (see `Profile` precedent).
- Locale dispatch gotcha: `<mod>_en_US` procs calling `f.foo()` resolve **statically** to en. Cross-locale composite procs (profile/date) must qualify modules explicitly (`personMod.name(f)`) or reimplement locally.
- Seeded determinism: `newFaker(loc, seed = N)` in every test; assert shape, never live randomness.
