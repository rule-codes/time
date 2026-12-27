import Foundation
import Testing
import Time
import Time_Foundation_Integration

enum `Time.Members Tests` {}

extension `Time.Members Tests` {
    @Suite struct `Members` {
        @Test func `every subsecond and day unit survives encoding and decoding`() throws {
            #expect(try roundTripped(Time.Attosecond(7)) == Time.Attosecond(7))
            #expect(try roundTripped(Time.Day(7)) == Time.Day(7))
            #expect(try roundTripped(Time.Femtosecond(7)) == Time.Femtosecond(7))
            #expect(try roundTripped(Time.Microsecond(7)) == Time.Microsecond(7))
            #expect(try roundTripped(Time.Millisecond(7)) == Time.Millisecond(7))
            #expect(try roundTripped(Time.Minute(7)) == Time.Minute(7))
            #expect(try roundTripped(Time.Nanosecond(7)) == Time.Nanosecond(7))
            #expect(try roundTripped(Time.Picosecond(7)) == Time.Picosecond(7))
            #expect(try roundTripped(Time.Second(7)) == Time.Second(7))
            #expect(try roundTripped(Time.Yoctosecond(7)) == Time.Yoctosecond(7))
            #expect(try roundTripped(Time.Zeptosecond(7)) == Time.Zeptosecond(7))
        }

        @Test func `the larger conversions follow from the seconds`() {
            #expect(Time.Conversion.Hours.day == 24)
            #expect(Time.Conversion.Minutes.hour == 60)
        }

        @Test func `components order by their value and start at zero`() throws {
            #expect(try Time.Day.Hour(1) < Time.Day.Hour(2))
            #expect(try Time.Hour.Minute(1) < Time.Hour.Minute(2))
            #expect(try Time.Minute.Second(1) < Time.Minute.Second(2))
            #expect(try Time.Second.Millisecond(1) < Time.Second.Millisecond(2))
            #expect(try Time.Millisecond.Microsecond(1) < Time.Millisecond.Microsecond(2))
            #expect(try Time.Microsecond.Nanosecond(1) < Time.Microsecond.Nanosecond(2))
            #expect(Time.Second.Millisecond.zero.value == 0)
            #expect(Time.Millisecond.Microsecond.zero.value == 0)
            #expect(Time.Microsecond.Nanosecond.zero.value == 0)
        }

        @Test func `an instant moves by a quantity of a unit and back`() throws {
            let start = Time.Instant(secondsSinceUnixEpoch: 10)
            #expect(try (start + Time.Second(5)).seconds == 15)
            #expect(try (start - Time.Second(5)).seconds == 5)
            #expect(try Time.Epoch.Unix.instant(after: .seconds(10)) == start)
            #expect(Time.Instant(_unchecked: (), secondsSinceUnixEpoch: 10, nanosecondFraction: 0) == start)
        }

        @Test func `offsets order by the instant they name`() throws {
            #expect(try Time.Instant.Offset<Time.Epoch.Unix, Time.Second>(1) < Time.Instant.Offset<Time.Epoch.Unix, Time.Second>(2))
        }

        @Test func `zones invert and compose`() throws {
            let two = try Time.Zone(hours: 2)
            let three = try Time.Zone(hours: 3)
            #expect(Time.Zone(by: two.offset) == two)
            #expect(try two.inverted() == Time.Zone(hours: -2))
            #expect(try two.composed(with: three) == Time.Zone(hours: 5))
        }

        @Test func `the system rule answers as Foundation's current time zone does`() {
            let instant = Time.Instant(secondsSinceUnixEpoch: 0)
            #expect(Time.Zone.Rule.system.offset(at: instant) == Time.Zone.Rule(TimeZone.current).offset(at: instant))
        }
    }
}

private func roundTripped<Value: Codable>(_ value: Value) throws -> Value {
    try JSONDecoder().decode(Value.self, from: JSONEncoder().encode(value))
}
