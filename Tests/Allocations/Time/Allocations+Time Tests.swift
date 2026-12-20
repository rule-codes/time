#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Difference
    import Tagged
    import Testing
    import Time

    extension Allocations {
        static let second = Swift.Duration.seconds(1)
        static let instant = Time.Instant(secondsSinceUnixEpoch: 1)
        static let attoseconds = Time.Attosecond(1)
        static let rule = Time.Zone.Rule { _ in .utc }
        typealias Offset = Time.Instant.Offset<Time.Epoch.Unix, Time.Second>

        @Test
        func `Time durations counted by hand`() {
            Self.record("Swift.Duration.in", expected: 0) { Benchmark.consume(Self.second.in) }
            Self.record("Tagged.offset(_:)", expected: 0) { Benchmark.consume(Time.Coordinate.offset(Self.second)) }
            Self.record("Time.Duration.Reading.init(_:)", expected: 0) {
                Benchmark.consume(Time.Duration.Reading(Self.second))
            }
            Self.record("Time.Duration.Reading.seconds", expected: 0) { Benchmark.consume(Self.second.in.seconds) }
            Self.record("Time.Duration.Reading.milliseconds", expected: 0) {
                Benchmark.consume(Self.second.in.milliseconds)
            }
            Self.record("Time.Duration.Reading.microseconds", expected: 0) {
                Benchmark.consume(Self.second.in.microseconds)
            }
            Self.record("Time.Duration.Reading.nanoseconds", expected: 0) {
                Benchmark.consume(Self.second.in.nanoseconds)
            }
        }

        @Test
        func `Time conversions counted by hand`() {
            Self.record("Time.Conversion.quantity(_:to:)", expected: 0) {
                do { Benchmark.consume(try Time.Conversion.quantity(Self.attoseconds, to: Time.Nanosecond.self)) } catch {}
            }
            Self.record("Time.Conversion.count(_:to:)", expected: 0) {
                do { Benchmark.consume(try Time.Conversion.count(Time.Second.count(1), to: Time.Millisecond.self)) } catch {}
            }
            Self.record("Time.Conversion.offset(_:to:)", expected: 0) {
                do { Benchmark.consume(try Time.Conversion.offset(Time.Second.offset(.zero), to: Time.Millisecond.self)) } catch {}
            }
        }

        @Test
        func `Time instants counted by hand`() {
            Self.record("Time.Instant.+(_:_:)", expected: 0) { Benchmark.consume(Self.instant + Self.second) }
            Self.record("Time.Instant.-(_:_:)", expected: 0) { Benchmark.consume(Self.instant - Self.second) }
            Self.record("Time.Instant.add(instant:duration:)", expected: 0) {
                Benchmark.consume(Time.Instant.add(instant: Self.instant, duration: Self.second))
            }
            Self.record("Time.Instant.subtract(duration:from:)", expected: 0) {
                Benchmark.consume(Time.Instant.subtract(duration: Self.second, from: Self.instant))
            }
            Self.record("Time.Instant.advanced(by: Swift.Duration)", expected: 0) {
                Benchmark.consume(Self.instant.advanced(by: Self.second))
            }
            Self.record("Time.Instant.advanced(by: Time.Quantity<Unit>)", expected: 0) {
                do { Benchmark.consume(try Self.instant.advanced(by: Time.Second(1))) } catch {}
            }
            Self.record("Time.Instant.advanced(exactly:)", expected: 0) {
                do { Benchmark.consume(try Self.instant.advanced(exactly: Self.second)) } catch {}
            }
            Self.record("Time.Instant.milliseconds(from:)", expected: 0) {
                Benchmark.consume(Time.Instant.milliseconds(from: Self.second))
            }
        }

        @Test
        func `Time epochs counted by hand`() {
            Self.record("Time.Epoch.`Protocol`.instant(after: Swift.Duration)", expected: 0) {
                Benchmark.consume(Time.Epoch.Unix.instant(after: Self.second))
            }
            Self.record("Time.Epoch.`Protocol`.instant(after: Time.Quantity<Unit>)", expected: 0) {
                do { Benchmark.consume(try Time.Epoch.Unix.instant(after: Time.Second(1))) } catch {}
            }
            Self.record("Time.Epoch.`Protocol`.instant(exactlyAfter:)", expected: 0) {
                do { Benchmark.consume(try Time.Epoch.Unix.instant(exactlyAfter: Self.second)) } catch {}
            }
            Self.record("Time.Epoch.`Protocol`.duration(to:)", expected: 0) {
                Benchmark.consume(Time.Epoch.Unix.duration(to: Self.instant))
            }
            Self.record("Time.Epoch.`Protocol`.displacement(to:)", expected: 0) {
                Benchmark.consume(Time.Epoch.Unix.displacement(to: Self.instant))
            }
            Self.record("Time.Instant.Offset.init(_: Time.Instant)", expected: 0) {
                Benchmark.consume(Offset(Self.instant))
            }
            Self.record("Time.Instant.Offset.init(_: Int64)", expected: 0) {
                do { Benchmark.consume(try Offset(Int64(1))) } catch {}
            }
            Self.record("Time.Instant.Offset.value", expected: 0) {
                do { Benchmark.consume(try Offset(Self.instant).value) } catch {}
            }
            Self.record("Time.Instant.Offset.<(_:_:)", expected: 0) {
                Benchmark.consume(Offset(Self.instant) < Offset(Self.instant))
            }
        }

        @Test
        func `Time zones counted by hand`() {
            Self.record("Time.Zone.init(offset:)", expected: 0) {
                Benchmark.consume(Time.Zone(offset: Time.Second.offset(.zero)))
            }
            Self.record("Time.Zone.init(by:)", expected: 0) {
                Benchmark.consume(Time.Zone(by: Time.Second.offset(.zero)))
            }
            Self.record("Time.Zone.Rule.offset(at:)", expected: 0) {
                Benchmark.consume(Self.rule.offset(at: Self.instant))
            }
            Self.record("Time.Zone.Rule.instant(local:ambiguous:skipped:)", expected: 0) {
                do { Benchmark.consume(try Self.rule.instant(local: Self.instant, ambiguous: .earlier, skipped: .later)) } catch {}
            }
        }

        @Test
        func `Time coding counted by hand`() {
            // CEILING: the standard library keeps a keyed coding container in a class box.
            Self.record("Time.Instant.encode(to:)", expected: 1) { do { try Self.instant.encode(to: Sink()) } catch {} }
            Self.record("Time.Instant.init(from:)", expected: 1) { do { Benchmark.consume(try Time.Instant(from: Source())) } catch {} }
            Self.units(Time.Day.self, "Day")
            Self.units(Time.Hour.self, "Hour")
            Self.units(Time.Minute.self, "Minute")
            Self.units(Time.Second.self, "Second")
            Self.units(Time.Millisecond.self, "Millisecond")
            Self.units(Time.Microsecond.self, "Microsecond")
            Self.units(Time.Nanosecond.self, "Nanosecond")
            Self.units(Time.Picosecond.self, "Picosecond")
            Self.units(Time.Femtosecond.self, "Femtosecond")
            Self.units(Time.Attosecond.self, "Attosecond")
            Self.units(Time.Zeptosecond.self, "Zeptosecond")
            Self.units(Time.Yoctosecond.self, "Yoctosecond")
        }

        static func units<Unit: Time.Unit & Codable>(_: Unit.Type, _ name: Swift.String) {
            let value = Unit(1)
            // CEILING: the standard library keeps a keyed coding container in a class box.
            Self.record("Time.\(name).encode(to:)", expected: 1) { do { try value.encode(to: Sink()) } catch {} }
            Self.record("Time.\(name).init(from:)", expected: 1) { do { Benchmark.consume(try Unit(from: Source())) } catch {} }
        }
    }
#endif
