extension Swift.Duration {
    public typealias `Protocol` = DurationProtocol
}

extension Swift.Duration {
    public var `in`: Time.Duration.Reading { Time.Duration.Reading(self) }
}
