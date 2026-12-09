discard """
  exitCode: 0
"""

import std/unittest
import faker

suite "geo":
  test "latitude range":
    let f = newFaker("en_US", seed = 21)
    for _ in 0..100:
      let v = f.latitude()
      check -90.0 <= v and v <= 90.0

  test "longitude range":
    let f = newFaker("en_US", seed = 21)
    for _ in 0..100:
      let v = f.longitude()
      check -180.0 <= v and v <= 180.0

  test "latlng":
    let f = newFaker("en_US", seed = 21)
    for _ in 0..20:
      let (lat, lng) = f.latlng()
      check -90.0 <= lat and lat <= 90.0
      check -180.0 <= lng and lng <= 180.0
      let c = f.coordinate()
      check -90.0 <= c.lat and c.lat <= 90.0
