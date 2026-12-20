#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Dependency
    import Testing
    import Time
    import Time_Dependency

    extension Allocations {
        @Test
        func `Time Dependency counted by hand`() {
            var values = __Dependency.Values()
            // CEILING: the values keep a key's value in a box, as Dependency.Values.subscript(_: K.Type) does.
            Self.record("Dependency.Values.timeZone", expected: 1) {
                values.timeZone = Time.Zone.Rule { _ in .utc }
                Benchmark.consume(values.timeZone)
            }
        }
    }
#endif
