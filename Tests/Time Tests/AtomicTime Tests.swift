import Difference
import Tagged
import Testing
import Time

enum `AtomicTime Tests` {}

extension `AtomicTime Tests` {
    @Suite struct `Temporal components preserve their distinct roles` {
        @Test func `every fractional component is preserved`() throws {
            for value: Cardinal in [0, 1, 123, 999] {
                #expect(try Time.Second.Millisecond(value).value == Int(bitPattern: value))
                #expect(try Time.Millisecond.Microsecond(value).value == Int(bitPattern: value))
                #expect(try Time.Microsecond.Nanosecond(value).value == Int(bitPattern: value))
                #expect(try Time.Nanosecond.Picosecond(value).value == Int(bitPattern: value))
                #expect(try Time.Picosecond.Femtosecond(value).value == Int(bitPattern: value))
                #expect(try Time.Femtosecond.Attosecond(value).value == Int(bitPattern: value))
                #expect(try Time.Attosecond.Zeptosecond(value).value == Int(bitPattern: value))
                #expect(try Time.Zeptosecond.Yoctosecond(value).value == Int(bitPattern: value))
            }
            for value: Cardinal in [1000, 1001] {
                #expect(throws: Time.Second.Millisecond.Error.self) { try Time.Second.Millisecond(value) }
                #expect(throws: Time.Millisecond.Microsecond.Error.self) { try Time.Millisecond.Microsecond(value) }
                #expect(throws: Time.Microsecond.Nanosecond.Error.self) { try Time.Microsecond.Nanosecond(value) }
                #expect(throws: Time.Nanosecond.Picosecond.Error.self) { try Time.Nanosecond.Picosecond(value) }
                #expect(throws: Time.Picosecond.Femtosecond.Error.self) { try Time.Picosecond.Femtosecond(value) }
                #expect(throws: Time.Femtosecond.Attosecond.Error.self) { try Time.Femtosecond.Attosecond(value) }
                #expect(throws: Time.Attosecond.Zeptosecond.Error.self) { try Time.Attosecond.Zeptosecond(value) }
                #expect(throws: Time.Zeptosecond.Yoctosecond.Error.self) { try Time.Zeptosecond.Yoctosecond(value) }
            }
            #expect(Time.Picosecond.Femtosecond.zero.value == 0)
            #expect(Time.Femtosecond.Attosecond.zero.value == 0)
            #expect(Time.Attosecond.Zeptosecond.zero.value == 0)
            #expect(Time.Zeptosecond.Yoctosecond.zero.value == 0)
        }

        @Test(arguments: [-172_801, -86_400, -1, 0, 1, 86_399, 86_400, 172_801])
        func `Dividing seconds yields whole days and a bounded remainder that reconstruct the input`(seconds: Int) {
            let components = Time.Conversion.components(fromSeconds: seconds)
            let clock = Time.Conversion.seconds(
                hour: components.hour,
                minute: components.minute,
                second: components.second
            )
            #expect(components.days * Time.Conversion.Seconds.day + Int(bitPattern: clock) == seconds)
            #expect((0..<Time.Conversion.Seconds.day).contains(Int(bitPattern: clock)))
        }

        @Test func `Instant translation preserves epoch displacements and fractional coordinates`() throws {
            let origin = try Time.Instant(secondsSinceUnixEpoch: -1, nanosecondFraction: 999_999_999)
            let epoch = Time.Epoch(reference: origin)
            let displacement = Swift.Duration.nanoseconds(2)
            let instant = epoch.instant(after: displacement)
            #expect(instant.seconds == 0)
            #expect(instant.nanoseconds == 1)
            #expect(epoch.duration(to: instant) == displacement)
            #expect(instant - displacement == origin)
            #expect(origin.advanced(by: displacement) == instant)
            #expect(origin + .zero == origin)
            #expect(
                try Time.nanoseconds(
                    millisecond: .init(123),
                    microsecond: .init(456),
                    nanosecond: .init(789)
                ) == Time.Nanosecond.count(123_456_789)
            )
        }

        @Test func `offsets have no calendar dependency`() throws {
            let offset = try Time.Zone.hours(-5, minutes: 30)
            #expect(offset == .seconds(-19_800))
            #expect(offset.offset.underlying == -19_800)
            #expect(offset.description == "-05:30")
            #expect(offset.hours == -5)
            #expect(offset.minutes == 30)
            #expect(Time.Zone.utc.isUTC)
            #expect(Time.Instant.milliseconds(from: nil) == -1)
            #expect(Time.Instant.milliseconds(from: .seconds(1)) == 1000)
            #expect(Swift.Duration.nanoseconds(500_000_000).in.seconds == 0.5)
        }
    }
}
