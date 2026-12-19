import Testing
import Time

enum `Time.Instant.Offset Tests` {}

extension `Time.Instant.Offset Tests` {
    @Suite struct `Time.Instant.Offset` {
        @Test(arguments: [Int64(-11_644_473_601), -1, 0, 1, 1_792_108_800])
        func `a whole count of seconds round trips from each epoch`(value: Int64) throws {
            let unix = Time.Instant.Offset<Time.Epoch.Unix, Time.Second>(value)
            #expect(try Time.Instant.Offset<Time.Epoch.Unix, Time.Second>(Time.Instant(unix)) == unix)
            let ntp = Time.Instant.Offset<Time.Epoch.NTP, Time.Second>(value)
            #expect(try Time.Instant.Offset<Time.Epoch.NTP, Time.Second>(Time.Instant(ntp)) == ntp)
            let windows = Time.Instant.Offset<Time.Epoch.Windows, Time.Millisecond>(value)
            #expect(try Time.Instant.Offset<Time.Epoch.Windows, Time.Millisecond>(Time.Instant(windows)) == windows)
        }

        @Test func `epochs place their zero on the Unix timeline`() throws {
            #expect(try Time.Instant(Time.Instant.Offset<Time.Epoch.Unix, Time.Second>(0)).seconds == 0)
            #expect(try Time.Instant(Time.Instant.Offset<Time.Epoch.NTP, Time.Second>(0)).seconds == -2_208_988_800)
            #expect(try Time.Instant(Time.Instant.Offset<Time.Epoch.Windows, Time.Second>(0)).seconds == -11_644_473_600)
            #expect(try Time.Instant.Offset<Time.Epoch.NTP, Time.Second>(Time.Instant(secondsSinceUnixEpoch: 0)).value == 2_208_988_800)
        }

        @Test func `a fraction of a unit rounds toward the past`() throws {
            let before = try Time.Instant(secondsSinceUnixEpoch: -1, nanosecondFraction: 500_000_000)
            #expect(try Time.Instant.Offset<Time.Epoch.Unix, Time.Second>(before).value == -1)
            let after = try Time.Instant(secondsSinceUnixEpoch: 1, nanosecondFraction: 999_999_999)
            #expect(try Time.Instant.Offset<Time.Epoch.Unix, Time.Second>(after).value == 1)
            #expect(try Time.Instant.Offset<Time.Epoch.Unix, Time.Millisecond>(after).value == 1_999)
        }

        @Test func `a count that leaves the instant range throws`() {
            #expect(throws: Time.Instant.Error.self) {
                try Time.Instant(Time.Instant.Offset<Time.Epoch.Unix, Time.Day>(Int64.max))
            }
        }
    }
}
