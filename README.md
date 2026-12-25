# time

Use the Time module when you need a wall-clock moment measured from the Unix epoch (Time.Instant), an exact amount of elapsed time in a named unit from Time.Day down to Time.Yoctosecond (any Time.Unit, converted with Time.Conversion), or a fixed UTC offset and the rule that picks one per instant (Time.Zone, Time.Zone.Rule).

Class: atom.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €1,000 a year.

## Install

- `.package(url: "https://github.com/rule-codes/time", branch: "main")`
- `.product(name: "Time", package: "time")`
- `.product(name: "Time Dependency", package: "time")`, which needs `traits: ["Dependency"]` on the `.package` line
- `.product(name: "Time Foundation Integration", package: "time")`
- `.product(name: "Time Quantity", package: "time")`, which needs `traits: ["Quantity"]` on the `.package` line
- `.product(name: "Time Test Support", package: "time")`

SwiftPM knows a package by the last part of its address, so an app that takes this package, directly or through another, and also wants davedelong/time must take davedelong/time as a copy or fork under another name and give its `Time` module an alias with `moduleAliases`.

SwiftPM knows a package by the last part of its address, so an app that takes this package, directly or through another, and also wants dreymonde/Time must take dreymonde/Time as a copy or fork under another name and give its `Time` module an alias with `moduleAliases`.

Module `Either` here has the same name as the one of pointfreeco/swift-prelude; to use both, write:

`.product(name: "Either", package: "swift-prelude", moduleAliases: ["Either": "PointFreeEither"])`

Module `Tagged` here has the same name as the one of pointfreeco/swift-tagged; to use both, write:

`.product(name: "Tagged", package: "swift-tagged", moduleAliases: ["Tagged": "PointFreeTagged"])`

## Products

- `Time` (library)
- `Time Dependency` (library)
- `Time Foundation Integration` (library)
- `Time Quantity` (library)
- `Time Test Support` (library)

## Traits

- `Affine`
- `Dependency`
- `Quantity`

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### Time

- `Time` (enum)
- `Time.Attosecond` (struct)
- `Time.Conversion` (enum)
- `Time.Conversion.Error` (enum)
- `Time.Conversion.Hours` (enum)
- `Time.Conversion.Minutes` (enum)
- `Time.Conversion.Seconds` (enum)
- `Time.Coordinate` (typealias)
- `Time.Count` (typealias)
- `Time.Day` (struct)
- `Time.Day.Hour` (struct)
- `Time.Day.Hour.Error` (enum)
- `Time.Duration` (enum)
- `Time.Duration.Reading` (struct)
- `Time.Epoch` (enum)
- `Time.Epoch.NTP` (enum)
- `Time.Epoch.Protocol` (protocol)
- `Time.Epoch.Unix` (enum)
- `Time.Epoch.Unix.Seconds` (typealias)
- `Time.Epoch.Windows` (enum)
- `Time.Femtosecond` (struct)
- `Time.Hour` (struct)
- `Time.Hour.Minute` (struct)
- `Time.Hour.Minute.Error` (enum)
- `Time.Instant` (struct)
- `Time.Instant.Duration` (typealias)
- `Time.Instant.Error` (enum)
- `Time.Instant.Offset` (struct)
- `Time.Microsecond` (struct)
- `Time.Microsecond.Nanosecond` (struct)
- `Time.Microsecond.Nanosecond.Error` (enum)
- `Time.Millisecond` (struct)
- `Time.Millisecond.Microsecond` (struct)
- `Time.Millisecond.Microsecond.Error` (enum)
- `Time.Minute` (struct)
- `Time.Minute.Second` (struct)
- `Time.Minute.Second.Error` (enum)
- `Time.Nanosecond` (struct)
- `Time.Offset` (typealias)
- `Time.Picosecond` (struct)
- `Time.Quantity` (typealias)
- `Time.Second` (struct)
- `Time.Second.Millisecond` (struct)
- `Time.Second.Millisecond.Error` (enum)
- `Time.Timezone` (typealias)
- `Time.Unit` (protocol)
- `Time.Yoctosecond` (struct)
- `Time.Zeptosecond` (struct)
- `Time.Zone` (struct)
- `Time.Zone.Rule` (struct)
- `Time.Zone.Rule.Policy` (enum)

### Time_Quantity

- `Time.Duration.Value` (typealias)

### Time_Test_Support

- `Time.Laws` (enum)

## Laws

- `Time.Laws.construction(seconds:nanoseconds:)`
- `Time.Laws.displacement(from:to:)`
- `Time.Laws.order(_:_:)`
