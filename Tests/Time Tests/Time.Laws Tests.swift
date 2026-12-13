import Testing
import Time_Test_Support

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
}
