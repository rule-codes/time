extension Swift.Duration {
    public typealias `Protocol` = DurationProtocol
}

extension Swift.Duration {
    /// The duration read in a unit of time, as a `Double`: `duration.in.seconds`.
    public var `in`: Time.Duration.Reading { Time.Duration.Reading(self) }

    @available(*, deprecated, renamed: "in.seconds")
    public var inSeconds: Double { self.in.seconds }

    @available(*, deprecated, renamed: "in.milliseconds")
    public var inMilliseconds: Double { self.in.milliseconds }

    @available(*, deprecated, renamed: "in.microseconds")
    public var inMicroseconds: Double { self.in.microseconds }

    @available(*, deprecated, renamed: "in.nanoseconds")
    public var inNanoseconds: Double { self.in.nanoseconds }
}

@available(*, deprecated, renamed: "Swift.Duration")
public typealias Duration = Swift.Duration
