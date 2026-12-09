=====
faker
=====

|gh-actions|

faker is a Nim package that generates fake data for you.
faker is heavily inspired by `Python Faker <https://github.com/joke2k/faker>`_.

**WIP**

.. contents:: Table of contents
   :depth: 3

Installation
============

.. code-block:: Bash

   nimble install faker

Usage
=====

Library
-------

.. code-block:: Nim

   import faker

   block:
     let fake = newFaker("ja_JP")
     echo fake.address()
     # -> 茨城県港区東三島31丁目3番16号

     echo fake.name()
     # -> 若松 香織

   block:
     # default locale is `LANG` environment variables

     let fake = newFaker()
     echo fake.address()
     # -> 94622 Cesar Camp Apt. 13 South Caitlyn, HI 35128

     echo fake.name()
     # -> Bruce Wagner DDS

CLI
----

.. code-block:: Bash

   $ faker address
   大阪府調布市湯宮27丁目24番12号

   # Set locale and run
   $ LANG=en_US.UTF-8 faker name
   Mr. Leonard Johns


Supported locale
================

I understand English, Japanese and Persian.

======  ===========
Locale  Description
======  ===========
en_US   English
ja_JP   Japanese
fa_IR   Persian
======  ===========

Providers
=========

TODO list.

- [x] base
- [x] faker.provider.address
- [x] faker.provider.automotive
- [x] faker.provider.bank
- [x] faker.provider.barcode
- [x] faker.provider.color
- [x] faker.provider.company
- [x] faker.provider.credit_card
- [x] faker.provider.currency
- [x] faker.provider.date_time
- [x] faker.provider.file
- [x] faker.provider.geo
- [x] faker.provider.internet
- [x] faker.provider.isbn
- [x] faker.provider.job
- [x] faker.provider.lorem
- [x] faker.provider.misc
- [x] faker.provider.person
- [x] faker.provider.phone_number
- [x] faker.provider.profile
- [x] faker.provider.python
- [x] faker.provider.ssn
- [x] faker.provider.user_agent

Roadmap
=======

Compared against `faker-js/faker <https://github.com/faker-js/faker>`_ (28 modules).
See ROADMAP.md for the full mapping table.

- [ ] Phase 1 — Consolidate: `string` (uuid/nanoid/alpha), `number` (int/float/binary/octal/hex), `helpers.fake` template + `multiple`, `date_time` (past/future/birthdate/weekday), `finance` (account/pin/transaction/bitcoin/ethereum)
- [ ] Phase 2 — Easy data lists: `animal`, `food`, `music`, `hacker`, `commerce`, `book` expansion (title/author/genre)
- [ ] Phase 3 — Technical: `git`, `database`, `image`, `airline`, `science`, `medical`, `vehicle`/`system` expansions
- [ ] Phase 4 — Locale depth: universal data gets ja_JP/fa_IR delegating wrappers; locale-sensitive gets real lists
- [ ] Phase 5 — Docs/CLI/CI: generated CLI (`--locale`, `--seed`, `--count`), README coverage table, migrate md5/sha1 to `checksums`

API document
============

* https://jiro4989.github.io/faker/faker.html

Development
===========

Adding new module
-----------------

You can generate a new module with `nimble genMod` task.
Run below.

.. code-block:: Bash

   $ nimble genMod new_module

Please see other module implements, and edit a generated module.

Update provider code
--------------------

You can update `src/faker/provider/*.nim` codes with `generator` tool.
Run below if you had edited a new module.

.. code-block:: Bash

   $ nimble tool
   $ ./tools/generator

See `src/faker/provider/*.nim`.
A new provider will be generated.

.. code-block: Bash

   $ ls -1 src/faker/provider/*.nim
   src/faker/provider/address.nim
   src/faker/provider/job.nim
   src/faker/provider/person.nim
   src/faker/provider/phone_number.nim
   src/faker/provider/new_module.nim # <--- New provider.
   src/faker/provider/util.nim

Pull request
============

Welcome :heart:

LICENSE
=======

MIT

.. |gh-actions| image:: https://github.com/jiro4989/faker/workflows/test/badge.svg
   :target: https://github.com/jiro4989/faker/actions
