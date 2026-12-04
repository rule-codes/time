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
            #expect(Time.Zone.seconds(Int16(-3600)) == Time.Zone(seconds: -3600))
            #expect(Time.Zone(seconds: UInt32(5400)).description == "+01:30")
            #expect(try Time.Zone(hours: Int8(-5), minutes: UInt8(30)).description == "-05:30")
            #expect(try Time.Zone(hours: 2) == Time.Zone.hours(Int64(2)))
            #expect(throws: Difference.Error.overflow) { try Time.Zone.hours(Int128.max) }
        }

        @Test func `the sub-second components count the nanoseconds of the second`() throws {
            let count = Time.nanoseconds(
                millisecond: try .init(Cardinal(UInt16(999))),
                microsecond: try .init(.zero),
                nanosecond: try .init(1)
            )
            #expect(count == Time.Nanosecond.count(999_000_001))
        }
    }
}
