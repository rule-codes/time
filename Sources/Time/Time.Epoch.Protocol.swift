extension Time.Epoch {
    public protocol `Protocol` {
        static var instant: Time.Instant { get }
    }
}

extension Time.Epoch.`Protocol` {
    public static func instant(after duration: Swift.Duration) -> Time.Instant {
        instant + duration
    }

    public static func duration(to other: Time.Instant) -> Swift.Duration {
        other - instant
    }

    public static func instant<Unit: Time.Unit>(
        after quantity: Time.Quantity<Unit>
    ) throws(Time.Instant.Error) -> Time.Instant {
        try instant.advanced(by: quantity)
    }

    public static func instant(exactlyAfter duration: Swift.Duration) throws(Time.Instant.Error) -> Time.Instant {
        try instant.advanced(exactly: duration)
    }

    public static func displacement(to other: Time.Instant) -> Time.Nanosecond {
        instant.displacement(to: other)
    }
}
