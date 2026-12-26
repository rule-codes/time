import Testing
import Time

@Suite struct `Time.Instant Tests` {
    @Test func `Unix epoch uses the instant`() {
        let later: Time.Instant = Time.Epoch.Unix.instant(after: .seconds(1))
        #expect(later.seconds == 1)
        #expect(Time.Epoch.Unix.instant == Time.Instant(secondsSinceUnixEpoch: 0))
    }

    @Test(
        arguments: [
            (Int64(-86_401), Int64(-172_800)), (-86_400, -86_400), (-86_399, -86_400), (-1, -86_400),
            (0, 0), (86_399, 0), (86_400, 86_400),
        ]
    )
    func `the day begins at or before the instant and ends one day later`(seconds: Int64, start: Int64) {
        let day = Time.Instant(secondsSinceUnixEpoch: seconds).day
        #expect(day.lowerBound == Time.Instant(secondsSinceUnixEpoch: start))
        #expect(day.upperBound == Time.Instant(secondsSinceUnixEpoch: start + 86_400))
    }

    @Test func `the day holds a fraction of the last second before the epoch`() throws {
        let instant = try Time.Instant(secondsSinceUnixEpoch: -1, nanosecondFraction: 999_999_999)
        #expect(instant.day.contains(instant))
        #expect(instant.day.upperBound == Time.Instant(secondsSinceUnixEpoch: 0))
    }

    @Test(
        arguments: [
            (Int64(-61), Int32(0), Int64(-61), Int64(-120)), (-1, 999_999_999, -1, -60), (0, 0, 0, 0),
            (0, 1, 0, 0), (59, 999_999_999, 59, 0), (60, 500_000_000, 60, 60),
        ]
    )
    func `an instant is floored to the unit boundary at or before it`(seconds: Int64, fraction: Int32, second: Int64, minute: Int64) throws {
        let instant = try Time.Instant(secondsSinceUnixEpoch: seconds, nanosecondFraction: fraction)
        #expect(instant.floored(to: Time.Second.self) == Time.Instant(secondsSinceUnixEpoch: second))
        #expect(instant.floored(to: Time.Minute.self) == Time.Instant(secondsSinceUnixEpoch: minute))
    }

    @Test(
        arguments: [
            (Int64(-61), Int32(0), Int64(-61), Int64(-60)), (-61, 1, -60, -60), (-1, 999_999_999, 0, 0), (0, 0, 0, 0),
            (0, 1, 1, 60), (59, 999_999_999, 60, 60), (60, 0, 60, 60), (60, 500_000_000, 61, 120),
        ]
    )
    func `an instant is ceiled to the unit boundary at or after it`(seconds: Int64, fraction: Int32, second: Int64, minute: Int64) throws {
        let instant = try Time.Instant(secondsSinceUnixEpoch: seconds, nanosecondFraction: fraction)
        #expect(instant.ceiled(to: Time.Second.self) == Time.Instant(secondsSinceUnixEpoch: second))
        #expect(instant.ceiled(to: Time.Minute.self) == Time.Instant(secondsSinceUnixEpoch: minute))
    }

    @Test func `the boundary is taken after the delay, and a part of a nanosecond counts`() throws {
        let moment = Time.Instant(secondsSinceUnixEpoch: 400)
        let afterFraction = moment.ceiled(to: Time.Second.self, after: .milliseconds(1_500))
        let afterAttosecond = moment.ceiled(to: Time.Second.self, after: Swift.Duration(secondsComponent: 0, attosecondsComponent: 1))
        let beforeAttosecond = moment.ceiled(to: Time.Second.self, after: Swift.Duration(secondsComponent: 0, attosecondsComponent: -1))
        let finest = moment.ceiled(to: Time.Picosecond.self, after: Swift.Duration(secondsComponent: 0, attosecondsComponent: 1))
        #expect(afterFraction == Time.Instant(secondsSinceUnixEpoch: 402))
        #expect(afterAttosecond == Time.Instant(secondsSinceUnixEpoch: 401))
        #expect(beforeAttosecond == moment)
        #expect(try finest == Time.Instant(secondsSinceUnixEpoch: 400, nanosecondFraction: 1))
    }

    @Test func `a boundary outside the range of instants ends at the last whole second`() throws {
        let last = Time.Instant(secondsSinceUnixEpoch: .max)
        let first = Time.Instant(secondsSinceUnixEpoch: .min)
        let pastLast = try Time.Instant(secondsSinceUnixEpoch: .max, nanosecondFraction: 1)
        let moment = Time.Instant(secondsSinceUnixEpoch: 400)
        let far = Swift.Duration(secondsComponent: .max, attosecondsComponent: 0)
        #expect(pastLast.ceiled(to: Time.Second.self) == last)
        #expect(last.ceiled(to: Time.Second.self) == last)
        #expect(moment.ceiled(to: Time.Second.self, after: far) == last)
        #expect(last.ceiled(to: Time.Second.self, after: far) == last)
        #expect(first.ceiled(to: Time.Second.self) == first)
        #expect(first.ceiled(to: Time.Second.self, after: .seconds(-1)) == first)
        #expect(first.ceiled(to: Time.Second.self, after: .seconds(Int64.min)) == first)
    }

    @Test func `a unit finer than the fraction leaves the instant`() throws {
        let instant = try Time.Instant(secondsSinceUnixEpoch: 1_798_200_000, nanosecondFraction: 123_456_789)
        let millisecond = try Time.Instant(secondsSinceUnixEpoch: 1_798_200_000, nanosecondFraction: 123_000_000)
        #expect(instant.floored(to: Time.Picosecond.self) == instant)
        #expect(instant.floored(to: Time.Millisecond.self) == millisecond)
    }
}
