extension Swift.Duration {
    public typealias `Protocol` = DurationProtocol
}

extension Swift.Duration {
    /// The duration read in a unit of time, as a `Double`: `duration.in.seconds`.
    public var `in`: Time.Duration.Reading { Time.Duration.Reading(self) }
}
