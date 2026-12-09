include interfaces

import file_en_US as en

proc fileExtension*(f: Faker, category=""): string =
  en.fileExtension(f, category)

proc fileName*(f: Faker, category="", extension=""): string =
  en.fileName(f, category, extension)

proc filePath*(f: Faker, depth=1, category="", extension=""): string =
  en.filePath(f, depth, category, extension)

proc mimeType*(f: Faker, category=""): string =
  en.mimeType(f, category)

proc unixDevice*(f: Faker, prefix=""): string =
  en.unixDevice(f, prefix)

proc unixPartition*(f: Faker, prefix=""): string =
  en.unixPartition(f, prefix)
