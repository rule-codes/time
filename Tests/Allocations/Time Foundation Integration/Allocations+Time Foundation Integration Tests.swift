#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Foundation
    import Testing
    import Time
    import Time_Foundation_Integration

    extension Allocations {
        @Test
        func `Time Foundation Integration counted by hand`() {
            let zone = Foundation.TimeZone(secondsFromGMT: 3_600) ?? .gmt
            // CEILING: the rule keeps the zone in the context of its closure.
            Self.record("Time.Zone.Rule.init(_:)", expected: 1) { Benchmark.consume(Time.Zone.Rule(zone)) }
            // CEILING: the rule keeps the current zone in the context of its closure.
            Self.record("Time.Zone.Rule.system", expected: 1) { Benchmark.consume(Time.Zone.Rule.system) }
        }
    }
#endif
