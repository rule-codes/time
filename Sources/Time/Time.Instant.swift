public import Coordinate
internal import Rational

extension Time {
    public struct Instant {
        private let coordinate: Time.Coordinate

        public init(
            secondsSinceUnixEpoch: Int64,
            nanosecondFraction: Int32 = 0
        ) throws(Time.Instant.Error) {
            guard nanosecondFraction >= 0 && nanosecondFraction < 1_000_000_000 else {
                throw .nanosecondOutOfRange(nanosecondFraction)
            }
            self.coordinate = Time.Coordinate.offset(.seconds(secondsSinceUnixEpoch) + .nanoseconds(nanosecondFraction))
        }

        private init(attoseconds: Int128) throws(Time.Instant.Error) {
            let seconds =
                attoseconds / 1_000_000_000_000_000_000
                - (attoseconds % 1_000_000_000_000_000_000 < 0 ? 1 : 0)
            guard Int64(exactly: seconds) != nil else { throw .overflow }
            self.coordinate = .offset(Swift.Duration(attoseconds: attoseconds))
        }
    }
}

extension Time.Instant {
    public var position: Coordinate::Coordinate<1, Int64> {
        Coordinate::Coordinate(rawValue: seconds)
    }

    public var nanoseconds: Int32 { components.nanoseconds }

    private var components: (seconds: Int64, nanoseconds: Int32) {
        let nanoseconds = coordinate.offset.attoseconds / 1_000_000_000
        let remainder = nanoseconds % 1_000_000_000
        let seconds = nanoseconds / 1_000_000_000 - (remainder < 0 ? 1 : 0)
        return (
            Int64(truncatingIfNeeded: seconds),
            Int32(remainder < 0 ? remainder + 1_000_000_000 : remainder)
        )
    }
}

extension Time.Instant {
    public var seconds: Int64 { components.seconds }

    public init(secondsSinceUnixEpoch: Int64) {
        self.coordinate = Time.Coordinate.offset(.seconds(secondsSinceUnixEpoch))
    }

    public init(
        _unchecked: Void,
        secondsSinceUnixEpoch: Int64,
        nanosecondFraction: Int32
    ) {
        precondition((0..<1_000_000_000).contains(nanosecondFraction))
        self.coordinate = Time.Coordinate.offset(.seconds(secondsSinceUnixEpoch) + .nanoseconds(nanosecondFraction))
    }

    public static func < (lhs: Self, rhs: Self) -> Bool {
        lhs.coordinate < rhs.coordinate
    }
}

extension Time.Instant {
    public func displacement(to other: Self) -> Time.Nanosecond {
        Time.Nanosecond(duration(to: other).attoseconds / 1_000_000_000)
    }

    public func advanced<Unit: Time.Unit>(
        by quantity: Time.Quantity<Unit>
    ) throws(Time.Instant.Error) -> Self {
        let converted: Time.Nanosecond
        do throws(Time.Conversion.Error) {
            converted = try Time.Conversion.quantity(quantity, to: Time.Nanosecond.self)
        } catch { throw .conversion(error) }
        let nanoseconds: Int128
        do throws(Rational.Error) {
            nanoseconds = try converted.value.integer(as: Int128.self)
        } catch {
            if error == .inexact { throw .precision }
            throw .overflow
        }
        let attoseconds = nanoseconds.multipliedReportingOverflow(by: 1_000_000_000)
        guard !attoseconds.overflow else { throw .overflow }
        return try advanced(exactly: Swift.Duration(attoseconds: attoseconds.partialValue))
    }

    public func advanced(by duration: Swift.Duration) -> Self {
        do throws(Time.Instant.Error) {
            return try advanced(exactly: duration)
        } catch { preconditionFailure("An instant moves by whole nanoseconds to an instant whose seconds fit in Int64") }
    }

    public func duration(to other: Self) -> Swift.Duration {
        other.coordinate.offset - coordinate.offset
    }

    public func advanced(exactly duration: Swift.Duration) throws(Time.Instant.Error) -> Self {
        guard duration.attoseconds % 1_000_000_000 == 0 else { throw .precision }
        let result = coordinate.offset.attoseconds.addingReportingOverflow(duration.attoseconds)
        guard !result.overflow else { throw .overflow }
        return try Self(attoseconds: result.partialValue)
    }

    public func advanced(clamping duration: Swift.Duration) -> Self {
        let last: Int128 = 9_223_372_036_854_775_807_999_999_999_000_000_000
        let end = min(attoseconds(after: duration), last)
        let excess = end % 1_000_000_000
        do throws(Time.Instant.Error) {
            return try Self(attoseconds: end &- (excess < 0 ? excess + 1_000_000_000 : excess))
        } catch {
            return Self(secondsSinceUnixEpoch: .min)
        }
    }

    public static func + (lhs: Self, rhs: Swift.Duration) -> Self { lhs.advanced(by: rhs) }

    public static func - (lhs: Self, rhs: Swift.Duration) -> Self {
        lhs.advanced(by: Swift.Duration(attoseconds: 0 &- rhs.attoseconds))
    }

    public static func - (lhs: Self, rhs: Self) -> Swift.Duration { rhs.duration(to: lhs) }
}

extension Time.Instant: Swift.Sendable {}

extension Time.Instant: Swift.Equatable {}

extension Time.Instant: Swift.Hashable {}

extension Time.Instant {
    public static func + <Unit: Time.Unit>(
        lhs: Time.Instant,
        rhs: Unit
    ) throws(Time.Instant.Error) -> Time.Instant {
        try lhs.advanced(by: rhs)
    }

    public static func - <Unit: Time.Unit>(
        lhs: Time.Instant,
        rhs: Unit
    ) throws(Time.Instant.Error) -> Time.Instant {
        try lhs.advanced(by: -rhs)
    }
}

extension Time.Instant: Swift.Comparable {}

extension Time.Instant {
    public var day: Swift.Range<Time.Instant> {
        get throws(Time.Instant.Error) {
            let start = seconds.subtractingReportingOverflow(Time.Conversion.split(seconds).clock)
            let end = start.partialValue.addingReportingOverflow(Int64(Time.Conversion.Seconds.day))
            guard !start.overflow && !end.overflow else { throw .overflow }
            return Time.Instant(secondsSinceUnixEpoch: start.partialValue)..<Time.Instant(secondsSinceUnixEpoch: end.partialValue)
        }
    }
}

extension Time.Instant {
    public func floored(to _: Time.Second.Type) -> Time.Instant { Time.Instant(secondsSinceUnixEpoch: seconds) }

    public func floored<Unit: Time.Unit>(to _: Unit.Type) throws(Time.Instant.Error) -> Time.Instant {
        let start: Time.Nanosecond
        do throws(Time.Conversion.Error) {
            let elapsed = try Time.Epoch.Unix.displacement(to: self).converted(to: Unit.self)
            start = try Unit(Rational(elapsed.value.floor)).converted(to: Time.Nanosecond.self)
        } catch { throw .conversion(error) }
        return try Time.Epoch.Unix.instant(after: start)
    }

    public func ceiled(to _: Time.Second.Type, after delay: Swift.Duration = .zero) -> Time.Instant {
        let end = attoseconds(after: delay)
        let seconds = end / 1_000_000_000_000_000_000 + (end % 1_000_000_000_000_000_000 > 0 ? 1 : 0)
        return Time.Instant(secondsSinceUnixEpoch: Int64(clamping: seconds))
    }

    public func ceiled<Unit: Time.Unit>(
        to _: Unit.Type,
        after delay: Swift.Duration = .zero
    ) throws(Time.Instant.Error) -> Time.Instant {
        let end = attoseconds(after: delay)
        let boundary: Time.Nanosecond
        do throws(Time.Conversion.Error) {
            let elapsed = try Time.Attosecond(end).converted(to: Unit.self)
            boundary = try Unit(Rational(elapsed.value.ceiling)).converted(to: Time.Nanosecond.self)
        } catch { throw .conversion(error) }
        do throws(Time.Instant.Error) {
            guard let nanoseconds = boundary.value.ceiling.exactly(Int128.self) else { throw .overflow }
            let attoseconds = nanoseconds.multipliedReportingOverflow(by: 1_000_000_000)
            guard !attoseconds.overflow else { throw .overflow }
            return try Self(attoseconds: attoseconds.partialValue)
        } catch { return Time.Instant(secondsSinceUnixEpoch: end < 0 ? .min : .max) }
    }

    private func attoseconds(after delay: Swift.Duration) -> Int128 {
        let sum = coordinate.offset.attoseconds.addingReportingOverflow(delay.attoseconds)
        return sum.overflow ? (delay.attoseconds < 0 ? .min : .max) : sum.partialValue
    }
}
