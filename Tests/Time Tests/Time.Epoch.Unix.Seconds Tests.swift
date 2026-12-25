import Testing
import Time

@Suite struct `Time.Epoch.Unix.Seconds Tests` {
    @Test func `count the whole seconds since the Unix epoch`() throws {
        let instant = Time.Instant(secondsSinceUnixEpoch: 1_800_000_000)
        #expect(try Time.Epoch.Unix.Seconds(instant).value == 1_800_000_000)
        #expect(try Time.Epoch.Unix.Seconds(1_800_000_000).instant == instant)
    }
}
