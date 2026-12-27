import Testing
import Time

enum `Time.Instant.Offset Tests` {}

extension `Time.Instant.Offset Tests` {
    @Suite struct `Time.Instant.Offset` {
        @Test(arguments: [Int64(-11_644_473_601), -1, 0, 1, 1_792_108_800])
        func `a whole count round trips from each epoch`(value: Int64) throws {
            #expect(try Time.Instant.Offset<Time.Epoch.Unix, Time.Second>(value).value == value)
            #expect(try Time.Instant.Offset<Time.Epoch.NTP, Time.Second>(value).value == value)
            #expect(try Time.Instant.Offset<Time.Epoch.Windows, Time.Millisecond>(value).value == value)
        }

        @Test func `epochs place their zero on the Unix timeline`() throws {
            #expect(try Time.Instant.Offset<Time.Epoch.Unix, Time.Second>(0).instant.seconds == 0)
            #expect(try Time.Instant.Offset<Time.Epoch.NTP, Time.Second>(0).instant.seconds == -2_208_988_800)
            #expect(try Time.Instant.Offset<Time.Epoch.Windows, Time.Second>(0).instant.seconds == -11_644_473_600)
            #expect(try Time.Instant.Offset<Time.Epoch.NTP, Time.Second>(Time.Instant(secondsSinceUnixEpoch: 0)).value == 2_208_988_800)
        }

        @Test func `a fraction of a unit rounds toward the past`() throws {
            let before = try Time.Instant(secondsSinceUnixEpoch: -1, nanosecondFraction: 500_000_000)
            #expect(try Time.Instant.Offset<Time.Epoch.Unix, Time.Second>(before).value == -1)
            let after = try Time.Instant(secondsSinceUnixEpoch: 1, nanosecondFraction: 999_999_999)
            #expect(try Time.Instant.Offset<Time.Epoch.Unix, Time.Second>(after).value == 1)
            #expect(try Time.Instant.Offset<Time.Epoch.Unix, Time.Millisecond>(after).value == 1_999)
        }

        @Test func `a unit without a length counts nothing`() {
            #expect(throws: Time.Instant.Error.conversion(.zeroFactor)) {
                try Time.Instant.Offset<Time.Epoch.Unix, Zero>(Time.Instant(secondsSinceUnixEpoch: 1)).value
            }
        }

        @Test func `a count outside the range of instants throws`() {
            #expect(throws: Time.Instant.Error.self) {
                try Time.Instant.Offset<Time.Epoch.Unix, Time.Day>(Int64.max)
            }
            let late = Time.Instant(secondsSinceUnixEpoch: Int64.max)
            #expect(throws: Time.Instant.Error.overflow) {
                try Time.Instant.Offset<Time.Epoch.Unix, Time.Nanosecond>(late).value
            }
        }
    }
}

private struct Zero: Time.Unit {
    let value: Rational
    init(_ value: Rational) { self.value = value }
    static var seconds: Ratio<Self, Time.Second> { .zero }
}
