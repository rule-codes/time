#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Testing
    import Time
    import Time_Quantity

    extension Allocations {
        @Test
        func `Time Quantity counted by hand`() {
            Self.record("Time.Duration.seconds(_: Scalar)", expected: 0) {
                Benchmark.consume(Time.Duration.seconds(Swift.Double(1)))
            }
            Self.record("Time.Duration.seconds(_: Swift.Duration)", expected: 0) {
                let seconds: Time.Duration.Value<Swift.Double> = Time.Duration.seconds(Swift.Duration.seconds(1))
                Benchmark.consume(seconds)
            }
        }
    }
#endif
