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
}
