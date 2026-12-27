import Testing
import Time

@Suite struct `Time.Instant Tests` {
    @Test func `Unix epoch uses the instant`() throws {
        let later: Time.Instant = try Time.Epoch.Unix.instant(after: .seconds(1))
        #expect(later.seconds == 1)
        #expect(Time.Epoch.Unix.instant == Time.Instant(secondsSinceUnixEpoch: 0))
        #expect(throws: Time.Instant.Error.overflow) { try Time.Epoch.NTP.instant(after: .seconds(Int64.min)) }
    }

    @Test(
        arguments: [
            (Int64(-86_401), Int64(-172_800)), (-86_400, -86_400), (-86_399, -86_400), (-1, -86_400),
            (0, 0), (86_399, 0), (86_400, 86_400),
        ]
    )
    func `the day begins at or before the instant and ends one day later`(seconds: Int64, start: Int64) throws {
        let day = try Time.Instant(secondsSinceUnixEpoch: seconds).day
        #expect(day.lowerBound == Time.Instant(secondsSinceUnixEpoch: start))
        #expect(day.upperBound == Time.Instant(secondsSinceUnixEpoch: start + 86_400))
    }

    @Test func `the day holds a fraction of the last second before the epoch`() throws {
        let instant = try Time.Instant(secondsSinceUnixEpoch: -1, nanosecondFraction: 999_999_999)
        #expect(try instant.day.contains(instant))
        #expect(try instant.day.upperBound == Time.Instant(secondsSinceUnixEpoch: 0))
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
        #expect(try instant.floored(to: Time.Minute.self) == Time.Instant(secondsSinceUnixEpoch: minute))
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
        #expect(try instant.ceiled(to: Time.Minute.self) == Time.Instant(secondsSinceUnixEpoch: minute))
    }

    @Test func `the boundary is taken after the delay, and a part of a nanosecond counts`() throws {
        let moment = Time.Instant(secondsSinceUnixEpoch: 400)
        let afterFraction = moment.ceiled(to: Time.Second.self, after: .milliseconds(1_500))
        let afterAttosecond = moment.ceiled(to: Time.Second.self, after: Swift.Duration(secondsComponent: 0, attosecondsComponent: 1))
        let beforeAttosecond = moment.ceiled(to: Time.Second.self, after: Swift.Duration(secondsComponent: 0, attosecondsComponent: -1))
        let finest = try moment.ceiled(to: Time.Picosecond.self, after: Swift.Duration(secondsComponent: 0, attosecondsComponent: 1))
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
        #expect(try instant.floored(to: Time.Picosecond.self) == instant)
        #expect(try instant.floored(to: Time.Millisecond.self) == millisecond)
    }

    @Test func `a boundary outside the range of instants is refused below and is the last whole second above`() throws {
        let first = Time.Instant(secondsSinceUnixEpoch: .min)
        let last = Time.Instant(secondsSinceUnixEpoch: .max)
        #expect(throws: Time.Instant.Error.overflow) { try first.floored(to: Time.Minute.self) }
        #expect(try last.ceiled(to: Time.Minute.self) == last)
        #expect(try first.ceiled(to: Time.Minute.self, after: .seconds(-1)) == first + .seconds(8))
    }

    @Test func `a delay beyond the range of durations ends at the nearest instant`() throws {
        let after = Time.Instant(secondsSinceUnixEpoch: 1)
        let before = Time.Instant(secondsSinceUnixEpoch: -1)
        let longest = Swift.Duration(attoseconds: .max)
        let shortest = Swift.Duration(attoseconds: .min)
        #expect(after.ceiled(to: Time.Second.self, after: longest) == Time.Instant(secondsSinceUnixEpoch: .max))
        #expect(before.ceiled(to: Time.Second.self, after: shortest) == Time.Instant(secondsSinceUnixEpoch: .min))
        #expect(try after.ceiled(to: Time.Minute.self, after: longest) == Time.Instant(secondsSinceUnixEpoch: .max))
        #expect(try before.ceiled(to: Time.Minute.self, after: shortest) == Time.Instant(secondsSinceUnixEpoch: .min))
    }

    @Test(
        arguments: [Int64.min, Int64.min + 1, -86_401, -1, 0, 1, 59, 1_792_108_800, Int64.max - 1, Int64.max],
        [Int32(0), 1, 500_000_000, 999_999_999]
    )
    func `a whole second is found as any unit of that length is`(seconds: Int64, fraction: Int32) throws {
        let instant = try Time.Instant(secondsSinceUnixEpoch: seconds, nanosecondFraction: fraction)
        #expect(try instant.floored(to: Time.Second.self) == instant.floored(to: Beat.self))
        for delay in [Swift.Duration.zero, .nanoseconds(1), .nanoseconds(-1), .milliseconds(1_500), .seconds(Int64.max), .seconds(Int64.min)] {
            #expect(try instant.ceiled(to: Time.Second.self, after: delay) == instant.ceiled(to: Beat.self, after: delay))
        }
    }

    @Test func `a clamped advance is the exact one inside the range of instants, and ends at the nearest instant outside it`() throws {
        let first = Time.Instant(secondsSinceUnixEpoch: .min)
        let last = try Time.Instant(secondsSinceUnixEpoch: .max, nanosecondFraction: 999_999_999)
        let moment = try Time.Instant(secondsSinceUnixEpoch: 400, nanosecondFraction: 5)
        for step in [Swift.Duration.zero, .nanoseconds(1), .nanoseconds(-6), .seconds(300), .seconds(-401)] {
            #expect(moment.advanced(clamping: step) == moment + step)
        }
        #expect(last.advanced(clamping: .zero) == last)
        #expect(last.advanced(clamping: .nanoseconds(1)) == last)
        #expect(last.advanced(clamping: .nanoseconds(-1)) == last - .nanoseconds(1))
        #expect(first.advanced(clamping: .zero) == first)
        #expect(first.advanced(clamping: .nanoseconds(-1)) == first)
        #expect(first.advanced(clamping: .nanoseconds(1)) == first + .nanoseconds(1))
        #expect(moment.advanced(clamping: Swift.Duration(attoseconds: .max)) == last)
        #expect(moment.advanced(clamping: Swift.Duration(attoseconds: .min)) == first)
    }

    @Test func `a clamped advance goes back to the whole nanosecond at or before its end`() {
        let epoch = Time.Instant(secondsSinceUnixEpoch: 0)
        #expect(epoch.advanced(clamping: Swift.Duration(attoseconds: 1_999_999_999)) == epoch + .nanoseconds(1))
        #expect(epoch.advanced(clamping: Swift.Duration(attoseconds: -1)) == epoch - .nanoseconds(1))
        #expect(epoch.advanced(clamping: Swift.Duration(attoseconds: -1_000_000_000)) == epoch - .nanoseconds(1))
    }

    @Test func `a unit longer than the range of durations ends at the last whole second`() throws {
        let instant = Time.Instant(secondsSinceUnixEpoch: 1)
        #expect(try instant.ceiled(to: Endless.self) == Time.Instant(secondsSinceUnixEpoch: .max))
        #expect(try instant.floored(to: Endless.self) == Time.Instant(secondsSinceUnixEpoch: 0))
    }

    @Test func `a unit without a positive length has no boundaries`() {
        let instant = Time.Instant(secondsSinceUnixEpoch: 1)
        #expect(throws: Time.Instant.Error.conversion(.zeroFactor)) { try instant.floored(to: Zero.self) }
        #expect(throws: Time.Instant.Error.conversion(.zeroFactor)) { try instant.ceiled(to: Zero.self) }
    }

    @Test func `a day that begins or ends outside the range of instants is refused`() throws {
        #expect(throws: Time.Instant.Error.overflow) { try Time.Instant(secondsSinceUnixEpoch: .min).day }
        #expect(throws: Time.Instant.Error.overflow) { try Time.Instant(secondsSinceUnixEpoch: .max).day }
        let whole = Int64.max / 86_400 * 86_400
        let last = try Time.Instant(secondsSinceUnixEpoch: whole - 1).day
        #expect(last.upperBound == Time.Instant(secondsSinceUnixEpoch: whole))
    }

    #if os(macOS) || os(Linux) || os(Windows)
        @Test func `an unchecked fraction of a second is at least 0 and below 1,000,000,000 nanoseconds`() async throws {
            let last = Time.Instant(_unchecked: (), secondsSinceUnixEpoch: 0, nanosecondFraction: 999_999_999)
            #expect(try last == Time.Instant(secondsSinceUnixEpoch: 0, nanosecondFraction: 999_999_999))
            await #expect(processExitsWith: .failure) {
                _ = Time.Instant(_unchecked: (), secondsSinceUnixEpoch: 0, nanosecondFraction: 1_000_000_000)
            }
            await #expect(processExitsWith: .failure) {
                _ = Time.Instant(_unchecked: (), secondsSinceUnixEpoch: 0, nanosecondFraction: -1)
            }
        }

        @Test func `an instant moves by a duration to the last instant, and stops past it or between nanoseconds`() async throws {
            let last = try Time.Instant(secondsSinceUnixEpoch: .max, nanosecondFraction: 999_999_999)
            #expect(Time.Instant(secondsSinceUnixEpoch: .max) + .nanoseconds(999_999_999) == last)
            #expect(Time.Instant(secondsSinceUnixEpoch: .min) + .zero == Time.Instant(secondsSinceUnixEpoch: .min))
            await #expect(processExitsWith: .failure) {
                _ = Time.Instant(secondsSinceUnixEpoch: .max) + .seconds(1)
            }
            await #expect(processExitsWith: .failure) {
                _ = Time.Instant(secondsSinceUnixEpoch: .min) - .nanoseconds(1)
            }
            await #expect(processExitsWith: .failure) {
                _ = Time.Instant(secondsSinceUnixEpoch: 0).advanced(by: Swift.Duration(attoseconds: 1))
            }
        }
    #endif
}

private struct Beat: Time.Unit {
    let value: Rational
    init(_ value: Rational) { self.value = value }
    static var seconds: Ratio<Self, Time.Second> { Ratio(Rational.one) }
}

private struct Endless: Time.Unit {
    let value: Rational
    init(_ value: Rational) { self.value = value }
    static var seconds: Ratio<Self, Time.Second> { Ratio(Rational(Int128.max)) }
}

private struct Zero: Time.Unit {
    let value: Rational
    init(_ value: Rational) { self.value = value }
    static var seconds: Ratio<Self, Time.Second> { .zero }
}
