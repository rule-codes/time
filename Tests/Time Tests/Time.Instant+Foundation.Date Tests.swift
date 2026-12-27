import Foundation
import Testing
import Time
import Time_Foundation_Integration

enum `Time.Instant+Foundation.Date Tests` {}

extension `Time.Instant+Foundation.Date Tests` {
    @Suite
    struct `Time.Instant converts to and from Foundation.Date` {

        @Test
        func `the Unix epoch maps to the reference date`() throws {
            let instant = try Time.Instant(Foundation.Date(timeIntervalSince1970: 0))
            #expect(instant.seconds == 0)
            #expect(instant.nanoseconds == 0)
            #expect(Foundation.Date(Time.Instant(secondsSinceUnixEpoch: 0)) == Foundation.Date(timeIntervalSince1970: 0))
        }

        @Test
        func `a positive fractional date keeps its nanoseconds`() throws {
            let instant = try Time.Instant(Foundation.Date(timeIntervalSince1970: 1_700_000_000.25))
            #expect(instant.seconds == 1_700_000_000)
            #expect(instant.nanoseconds == 250_000_000)
        }

        @Test
        func `a negative fractional date floors its seconds`() throws {
            let instant = try Time.Instant(Foundation.Date(timeIntervalSince1970: -1.5))
            #expect(instant.seconds == -2)
            #expect(instant.nanoseconds == 500_000_000)
        }

        @Test
        func `an instant round-trips through a date`() throws {
            let instant = try Time.Instant(secondsSinceUnixEpoch: 1_234_567_890, nanosecondFraction: 125_000_000)
            #expect(try Time.Instant(Foundation.Date(instant)) == instant)
        }

        @Test
        func `a date round-trips through an instant within a microsecond`() throws {
            let date = Foundation.Date(timeIntervalSince1970: 987_654_321.123456)
            let back = Foundation.Date(try Time.Instant(date))
            #expect(abs(back.timeIntervalSince(date)) < 0.000_001)
        }

        @Test
        func `the dates around a whole second keep their order and never fill the second`() throws {
            for second in [-4_000_000_000.0, -8_388_608, -1, 0, 1, 8_388_608, 978_307_200, 4_000_000_000] {
                let date = Foundation.Date(timeIntervalSince1970: second)
                let before = Foundation.Date(timeIntervalSinceReferenceDate: date.timeIntervalSinceReferenceDate.nextDown)
                let instant = try Time.Instant(date)
                #expect(instant == Time.Instant(secondsSinceUnixEpoch: Int64(second)))
                #expect(try Time.Instant(before) <= instant)
            }
        }

        @Test
        func `the last date before the seconds overflow keeps its second`() throws {
            let last = Double(sign: .plus, exponent: 62, significand: 2 - Double.ulpOfOne)
            #expect(try Time.Instant(Foundation.Date(timeIntervalSince1970: last)).seconds == Int64(last))
        }

        @Test(arguments: [Double.infinity, -Double.infinity, Double.nan, 1e30])
        func `an unrepresentable date throws overflow`(_ interval: Double) {
            #expect(throws: Time.Instant.Error.overflow) {
                try Time.Instant(Foundation.Date(timeIntervalSince1970: interval))
            }
        }
    }
}
