import Testing
import Time

@Test func `Unix epoch uses the instant`() {
    let later: Time.Instant = Time.Epoch.Unix.instant(after: .seconds(1))
    #expect(later.seconds == 1)
    #expect(Time.Epoch.Unix.instant == Time.Instant(secondsSinceUnixEpoch: 0))
}
