extension Time {
    public struct Epoch<Reference> {
        public let reference: Reference

        public init(reference: Reference) {
            self.reference = reference
        }
    }
}

extension Time.Epoch {
    @available(*, deprecated, renamed: "reference")
    public var referenceDate: Reference { reference }

    @available(*, deprecated, renamed: "init(reference:)")
    public init(referenceDate: Reference) {
        self.init(reference: referenceDate)
    }
}

extension Time.Epoch: Swift.Sendable where Reference: Swift.Sendable {}

extension Time.Epoch: Swift.Equatable where Reference: Swift.Equatable {}

extension Time.Epoch: Swift.Hashable where Reference: Swift.Hashable {}

extension Time.Epoch where Reference == Time.Instant {
    public func instant(after duration: Swift.Duration) -> Time.Instant {
        reference + duration
    }

    public func duration(to instant: Time.Instant) -> Swift.Duration {
        instant - reference
    }
}

extension Time.Epoch where Reference == Time.Instant {
    public func instant<Unit: Time.Unit>(
        after quantity: Time.Quantity<Unit>
    ) throws(Time.Instant.Error) -> Time.Instant {
        try reference.advanced(by: quantity)
    }

    public func instant(exactlyAfter duration: Swift.Duration) throws(Time.Instant.Error) -> Time.Instant {
        try reference.advanced(exactly: duration)
    }

    public func displacement(to instant: Time.Instant) -> Time.Nanosecond {
        reference.displacement(to: instant)
    }
}
