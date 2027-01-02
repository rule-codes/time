import Rational
import Testing
import Time_Test_Support

private enum Millennium: Time.Epoch.`Protocol` {
    static var instant: Time.Instant { Time.Instant(secondsSinceUnixEpoch: 946_684_800) }
}

@Suite struct `Time.Laws Tests` {
    @Test(arguments: [
        (Int64(0), Int32(0)), (1, 999_999_999), (-1, 1), (1_700_000_000, 0), (0, -1), (0, 1_000_000_000),
    ])
    func `an instant keeps its seconds and nanoseconds, or refuses the fraction`(seconds: Int64, nanoseconds: Int32) {
        #expect(Time.Laws.construction(seconds: seconds, nanoseconds: nanoseconds))
    }

    @Test func `instants order as their seconds and nanoseconds`() throws {
        let instants = [
            Time.Instant(secondsSinceUnixEpoch: -2),
            try Time.Instant(secondsSinceUnixEpoch: -2, nanosecondFraction: 5),
            Time.Instant(secondsSinceUnixEpoch: 0),
            try Time.Instant(secondsSinceUnixEpoch: 0, nanosecondFraction: 999_999_999),
            Time.Instant(secondsSinceUnixEpoch: 1),
        ]
        for earlier in instants {
            for later in instants {
                #expect(Time.Laws.order(earlier, later))
                #expect(Time.Laws.displacement(from: earlier, to: later))
            }
        }
    }

    @Test(arguments: [Rational(0), Rational(1), Rational(-7)])
    func `every unit keeps its value and counts a positive part of a second`(value: Rational) {
        #expect(Time.Laws.unit(Time.Day.self, of: value))
        #expect(Time.Laws.unit(Time.Hour.self, of: value))
        #expect(Time.Laws.unit(Time.Minute.self, of: value))
        #expect(Time.Laws.unit(Time.Second.self, of: value))
        #expect(Time.Laws.unit(Time.Millisecond.self, of: value))
        #expect(Time.Laws.unit(Time.Microsecond.self, of: value))
        #expect(Time.Laws.unit(Time.Nanosecond.self, of: value))
        #expect(Time.Laws.unit(Time.Picosecond.self, of: value))
        #expect(Time.Laws.unit(Time.Femtosecond.self, of: value))
        #expect(Time.Laws.unit(Time.Attosecond.self, of: value))
        #expect(Time.Laws.unit(Time.Zeptosecond.self, of: value))
        #expect(Time.Laws.unit(Time.Yoctosecond.self, of: value))
    }

    @Test(arguments: [Int64(-1), 0, 946_684_800, 1_700_000_000])
    func `an epoch is one instant that reaches every other`(seconds: Int64) {
        #expect(Time.Laws.epoch(Millennium.self, reaches: Time.Instant(secondsSinceUnixEpoch: seconds)))
    }
}
