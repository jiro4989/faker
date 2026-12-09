include interfaces

import geo_en_US as en

proc latitude*(f: Faker): float =
  en.latitude(f)

proc longitude*(f: Faker): float =
  en.longitude(f)

proc latlng*(f: Faker): tuple[lat: float, lng: float] =
  en.latlng(f)

proc coordinate*(f: Faker): tuple[lat: float, lng: float] =
  en.coordinate(f)
