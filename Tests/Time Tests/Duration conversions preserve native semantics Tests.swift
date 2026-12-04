import Testing
import Time

enum `Duration conversions preserve native semantics Tests` {}

extension `Duration conversions preserve native semantics Tests` {
    @Suite struct `Duration conversions preserve native semantics` {
        private func throughProtocol<D: Swift.Duration.`Protocol`>(_ value: D) -> D { value }

        @Test func `the protocol alias constrains to the native duration protocol`() {
            let native: Swift.Duration = throughProtocol(Swift.Duration.milliseconds(1250))
            let unqualified: Swift.Duration = native
            #expect(unqualified == .milliseconds(1250))
        }

        @Test(arguments: [
            (Swift.Duration.zero, 0.0, 0.0, 0.0, 0.0),
            (.seconds(2), 2.0, 2000.0, 2_000_000.0, 2_000_000_000.0),
            (.seconds(-2), -2.0, -2000.0, -2_000_000.0, -2_000_000_000.0),
            (.milliseconds(1250), 1.25, 1250.0, 1_250_000.0, 1_250_000_000.0),
            (.milliseconds(-1250), -1.25, -1250.0, -1_250_000.0, -1_250_000_000.0),
            (
                .init(secondsComponent: 1, attosecondsComponent: -500_000_000_000_000_000),
                0.5, 500.0, 500_000.0, 500_000_000.0
            ),
            (
                .init(secondsComponent: -1, attosecondsComponent: 500_000_000_000_000_000),
                -0.5, -500.0, -500_000.0, -500_000_000.0
            ),
        ])
        func `unit conversions preserve signed and fractional durations`(
            duration: Swift.Duration,
            seconds: Double,
            milliseconds: Double,
            microseconds: Double,
            nanoseconds: Double
        ) {
            #expect(duration.in.seconds == seconds)
            #expect(duration.in.milliseconds == milliseconds)
            #expect(duration.in.microseconds == microseconds)
            #expect(duration.in.nanoseconds == nanoseconds)
        }

        @Test(arguments: [Int128(1), -1])
        func `one attosecond retains its sign below nanosecond precision`(attoseconds: Int128) {
            let duration = Swift.Duration(attoseconds: attoseconds)
            let sign = attoseconds > 0 ? 1.0 : -1.0
            #expect(duration.in.seconds == sign * 1e-18)
            #expect(duration.in.milliseconds == sign * 1e-15)
            #expect(duration.in.microseconds == sign * 1e-12)
            #expect(duration.in.nanoseconds == sign * 1e-9)
        }

        @Test(arguments: [
            (
                Int128.max, UInt64(0x4422_725d_d1d2_43ac), UInt64(0x44c2_03af_9ee7_5616),
                UInt64(0x4561_9799_812d_ea11), UInt64(0x4601_2e0b_e826_d695)
            ),
            (
                Int128.min, UInt64(0xc422_725d_d1d2_43ac), UInt64(0xc4c2_03af_9ee7_5616),
                UInt64(0xc561_9799_812d_ea11), UInt64(0xc601_2e0b_e826_d695)
            ),
        ])
        func `native duration boundaries retain their floating point conversions`(
            attoseconds: Int128,
            seconds: UInt64,
            milliseconds: UInt64,
            microseconds: UInt64,
            nanoseconds: UInt64
        ) {
            let duration = Swift.Duration(attoseconds: attoseconds)
            #expect(duration.in.seconds.bitPattern == seconds)
            #expect(duration.in.milliseconds.bitPattern == milliseconds)
            #expect(duration.in.microseconds.bitPattern == microseconds)
            #expect(duration.in.nanoseconds.bitPattern == nanoseconds)
        }
    }
}
