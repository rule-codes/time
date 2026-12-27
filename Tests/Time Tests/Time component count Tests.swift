import Testing
import Time

enum `Time component count Tests` {}

extension `Time component count Tests` {
    @Suite struct `Clock components take a count and zones take any integer width` {
        @Test func `a clock component takes a count in its range`() throws {
            #expect(try Time.Day.Hour(23).value == 23)
            #expect(try Time.Hour.Minute(Cardinal(UInt8(59))).value == 59)
            #expect(try Time.Minute.Second(.zero).value == 0)
            #expect(try Time.Second.Millisecond(Cardinal(UInt64(999))).value == 999)
        }

        @Test func `a clock component rejects a count outside its range and reports it clamped to Int`() {
            #expect(throws: Time.Day.Hour.Error.invalidHour(24)) { try Time.Day.Hour(24) }
            #expect(throws: Time.Hour.Minute.Error.invalidMinute(Int.max)) { try Time.Hour.Minute(Cardinal(UInt.max)) }
        }

        @Test func `a zone accepts every integer type`() throws {
            #expect(try Time.Zone.seconds(Int16(-3600)) == Time.Zone(seconds: -3600))
            #expect(try Time.Zone(seconds: UInt32(5400)).description == "+01:30")
            #expect(try Time.Zone(hours: Int8(-5), minutes: UInt8(30)).description == "-05:30")
            #expect(try Time.Zone(hours: 2) == Time.Zone.hours(Int64(2)))
            #expect(throws: Difference.Error.overflow) { try Time.Zone.hours(Int128.max) }
        }

        @Test func `a zone takes every Difference and refuses seconds a Difference cannot hold`() throws {
            #expect(Time.Zone(seconds: Difference(exactly: Int.min)).inverted().offset.underlying.magnitude == Difference(exactly: Int.min).magnitude)
            #expect(try Time.Zone(seconds: UInt64.max).offset.underlying.magnitude.value == Cardinal(UInt.max))
            #expect(throws: Difference.Error.overflow) { try Time.Zone(seconds: Int128(UInt64.max) + 1) }
            #expect(throws: Difference.Error.overflow) { try Time.Zone.seconds(Int128.min) }
        }

        @Test func `a zone splits its offset into whole hours and the minutes beyond them`() throws {
            #expect(try Time.Zone(hours: 5, minutes: 45).hours == 5)
            #expect(try Time.Zone(hours: 5, minutes: 45).minutes == 45)
            #expect(try Time.Zone(seconds: UInt64.max).hours == 5_124_095_576_030_431)
        }

        @Test func `the sub-second components count the nanoseconds of the second`() throws {
            let count = Time.nanoseconds(
                millisecond: try .init(Cardinal(UInt16(999))),
                microsecond: try .init(.zero),
                nanosecond: try .init(1)
            )
            #expect(count == Time.Nanosecond.count(999_000_001))
            let largest = Time.nanoseconds(millisecond: try .init(999), microsecond: try .init(999), nanosecond: try .init(999))
            #expect(largest == Time.Nanosecond.count(999_999_999))
        }
    }
}
