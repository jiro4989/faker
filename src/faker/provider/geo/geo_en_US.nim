include interfaces

proc latitude*(f: Faker): float =
  ## Returns a random latitude (-90..90).
  runnableExamples:
    let f = newFaker("en_US")
    echo f.latitude()
  f.rand.rand(-90.0..90.0)

proc longitude*(f: Faker): float =
  ## Returns a random longitude (-180..180).
  runnableExamples:
    let f = newFaker("en_US")
    echo f.longitude()
  f.rand.rand(-180.0..180.0)

proc latlng*(f: Faker): tuple[lat: float, lng: float] =
  ## Returns a random (latitude, longitude) tuple.
  runnableExamples:
    let f = newFaker("en_US")
    echo f.latlng()
  (f.latitude(), f.longitude())

proc coordinate*(f: Faker): tuple[lat: float, lng: float] =
  ## Alias for latlng.
  runnableExamples:
    let f = newFaker("en_US")
    echo f.coordinate()
  f.latlng()
