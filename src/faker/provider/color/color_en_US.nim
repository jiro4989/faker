include interfaces

from std/strformat import `&`, `fmt`

const
  colorNames = @[
    "AliceBlue", "AntiqueWhite", "Aqua", "Aquamarine", "Azure",
    "Beige", "Bisque", "Black", "BlanchedAlmond", "Blue",
    "BlueViolet", "Brown", "BurlyWood", "CadetBlue", "Chartreuse",
    "Chocolate", "Coral", "CornflowerBlue", "Cornsilk", "Crimson",
    "Cyan", "DarkBlue", "DarkCyan", "DarkGoldenRod", "DarkGray",
    "DarkGreen", "DarkKhaki", "DarkMagenta", "DarkOliveGreen", "DarkOrange",
    "DarkOrchid", "DarkRed", "DarkSalmon", "DarkSeaGreen", "DarkSlateBlue",
    "DarkSlateGray", "DarkTurquoise", "DarkViolet", "DeepPink", "DeepSkyBlue",
    "DimGray", "DodgerBlue", "FireBrick", "FloralWhite", "ForestGreen",
    "Fuchsia", "Gainsboro", "GhostWhite", "Gold", "GoldenRod",
    "Gray", "Green", "GreenYellow", "HoneyDew", "HotPink",
    "IndianRed", "Indigo", "Ivory", "Khaki", "Lavender",
    "LavenderBlush", "LawnGreen", "LemonChiffon", "LightBlue", "LightCoral",
    "LightCyan", "LightGoldenRodYellow", "LightGray", "LightGreen", "LightPink",
    "LightSalmon", "LightSeaGreen", "LightSkyBlue", "LightSlateGray", "LightSteelBlue",
    "LightYellow", "Lime", "LimeGreen", "Linen", "Magenta",
    "Maroon", "MediumAquaMarine", "MediumBlue", "MediumOrchid", "MediumPurple",
    "MediumSeaGreen", "MediumSlateBlue", "MediumSpringGreen", "MediumTurquoise", "MediumVioletRed",
    "MidnightBlue", "MintCream", "MistyRose", "Moccasin", "NavajoWhite",
    "Navy", "OldLace", "Olive", "OliveDrab", "Orange",
    "OrangeRed", "Orchid", "PaleGoldenRod", "PaleGreen", "PaleTurquoise",
    "PaleVioletRed", "PapayaWhip", "PeachPuff", "Peru", "Pink",
    "Plum", "PowderBlue", "Purple", "Red", "RosyBrown",
    "RoyalBlue", "SaddleBrown", "Salmon", "SandyBrown", "SeaGreen",
    "SeaShell", "Sienna", "Silver", "SkyBlue", "SlateBlue",
    "SlateGray", "Snow", "SpringGreen", "SteelBlue", "Tan",
    "Teal", "Thistle", "Tomato", "Turquoise", "Violet",
    "Wheat", "White", "WhiteSmoke", "Yellow", "YellowGreen"
  ]

  safeColorNames = @[
    "black", "maroon", "green", "olive", "navy",
    "purple", "teal", "silver", "gray", "red",
    "lime", "yellow", "blue", "fuchsia", "aqua",
    "white"
  ]

  safeHexValues = @["00", "33", "66", "99", "CC", "FF"]

proc colorName*(f: Faker): string =
  ## Returns a random color name.
  runnableExamples:
    let f = newFaker("en_US")
    echo f.colorName()
  f.rand.sample(colorNames)

proc safeColorName*(f: Faker): string =
  ## Returns a random safe color name.
  runnableExamples:
    let f = newFaker("en_US")
    echo f.safeColorName()
  f.rand.sample(safeColorNames)

proc hexColor*(f: Faker): string =
  ## Returns a random hex color like `#A3C113`.
  runnableExamples:
    let f = newFaker("en_US")
    echo f.hexColor()
  let
    r = f.randomInt(0, 255)
    g = f.randomInt(0, 255)
    b = f.randomInt(0, 255)
  fmt"#{r:02X}{g:02X}{b:02X}"

proc safeHexColor*(f: Faker): string =
  ## Returns a random web-safe hex color.
  runnableExamples:
    let f = newFaker("en_US")
    echo f.safeHexColor()
  let
    r = f.rand.sample(safeHexValues)
    g = f.rand.sample(safeHexValues)
    b = f.rand.sample(safeHexValues)
  &"#{r}{g}{b}"

proc rgbColor*(f: Faker): string =
  ## Returns a random RGB color as `R,G,B`.
  runnableExamples:
    let f = newFaker("en_US")
    echo f.rgbColor()
  let
    r = f.randomInt(0, 255)
    g = f.randomInt(0, 255)
    b = f.randomInt(0, 255)
  &"{r},{g},{b}"

proc rgbCssColor*(f: Faker): string =
  ## Returns a random CSS rgb() color.
  runnableExamples:
    let f = newFaker("en_US")
    echo f.rgbCssColor()
  let
    r = f.randomInt(0, 255)
    g = f.randomInt(0, 255)
    b = f.randomInt(0, 255)
  &"rgb({r},{g},{b})"
