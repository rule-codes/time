import Testing
import Time

enum `Swift.Duration owner compatibility Tests` {}

extension `Swift.Duration owner compatibility Tests` {
    @Suite struct `Duration owner retains compatibility` {
        private func throughProtocol<D: Swift.Duration.`Protocol`>(
            _ value: D
        ) -> D { value }

        @Test func `the unqualified duration is the native duration`() {
            let native: Swift.Duration = throughProtocol(Swift.Duration.milliseconds(-1250))
            let unqualified: Swift.Duration = native
            #expect(unqualified == .milliseconds(-1250))
            #expect(unqualified.in.seconds == -1.25)
            #expect(unqualified.in.milliseconds == -1250)
            #expect(unqualified.in.microseconds == -1_250_000)
            #expect(unqualified.in.nanoseconds == -1_250_000_000)
        }

        @Test func `duration owner conversions include the native storage boundary`() {
            let duration = Swift.Duration(attoseconds: .max)
            #expect(duration.in.seconds.bitPattern == 0x4422_725d_d1d2_43ac)
            #expect(duration.in.milliseconds.bitPattern == 0x44c2_03af_9ee7_5616)
            #expect(duration.in.microseconds.bitPattern == 0x4561_9799_812d_ea11)
            #expect(duration.in.nanoseconds.bitPattern == 0x4601_2e0b_e826_d695)
        }
    }
}
