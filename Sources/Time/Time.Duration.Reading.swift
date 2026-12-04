extension Time.Duration {
    /// A `Swift.Duration` read in a unit of time, as a `Double`. Each value divides the exact attoseconds once,
    /// so it is the `Double` nearest to `attoseconds / 10^18` in that unit.
    public struct Reading {
        public let duration: Swift.Duration

        public init(_ duration: Swift.Duration) {
            self.duration = duration
        }
    }
}

extension Time.Duration.Reading {
    public var seconds: Double {
        Double(duration.attoseconds) / 1_000_000_000_000_000_000
    }

    public var milliseconds: Double {
        seconds * 1_000
    }

    public var microseconds: Double {
        seconds * 1_000_000
    }

    public var nanoseconds: Double {
        seconds * 1_000_000_000
    }
}

extension Time.Duration.Reading: Swift.Sendable {}

extension Time.Duration.Reading: Swift.Equatable {}

extension Time.Duration.Reading: Swift.Hashable {}
