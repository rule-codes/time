public import Coordinate
internal import Division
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

        private init(coordinate: Time.Coordinate) throws(Time.Instant.Error) {
            let attoseconds = coordinate.offset.attoseconds
            guard attoseconds % 1_000_000_000 == 0 else { throw .precision }
            let seconds =
                attoseconds / 1_000_000_000_000_000_000
                - (attoseconds % 1_000_000_000_000_000_000 < 0 ? 1 : 0)
            guard Int64(exactly: seconds) != nil else { throw .overflow }
            self.coordinate = coordinate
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
            Int64(seconds),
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
        Time.Nanosecond((other.coordinate.offset - coordinate.offset).attoseconds / 1_000_000_000)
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

    public func advanced(exactly duration: Swift.Duration) throws(Time.Instant.Error) -> Self {
        guard duration.attoseconds % 1_000_000_000 == 0 else { throw .precision }
        let result = coordinate.offset.attoseconds.addingReportingOverflow(duration.attoseconds)
        guard !result.overflow else { throw .overflow }
        return try Self(coordinate: Time.Coordinate.offset(.init(attoseconds: result.partialValue)))
    }

    public func duration(exactlyTo other: Self) throws(Time.Instant.Error) -> Swift.Duration {
        other.coordinate.offset - coordinate.offset
    }

    public static func add(instant: Self, duration: Swift.Duration) -> Self {
        do { return try instant.advanced(exactly: duration) } catch { preconditionFailure("Instant addition requires representable exact nanoseconds") }
    }

    public static func subtract(duration: Swift.Duration, from instant: Self) -> Self {
        precondition(
            duration.attoseconds % 1_000_000_000 == 0,
            "Instant arithmetic requires exact nanoseconds"
        )
        let result = instant.coordinate.offset.attoseconds.subtractingReportingOverflow(duration.attoseconds)
        precondition(!result.overflow, "Instant subtraction requires a representable coordinate")
        do {
            return try Self(coordinate: Time.Coordinate.offset(.init(attoseconds: result.partialValue)))
        } catch {
            preconditionFailure("Instant subtraction requires a representable coordinate")
        }
    }

    public static func duration(from: Self, to: Self) -> Swift.Duration {
        do { return try from.duration(exactlyTo: to) } catch { preconditionFailure("The displacement does not fit Swift.Duration") }
    }

    public static func + (lhs: Self, rhs: Swift.Duration) -> Self { add(instant: lhs, duration: rhs) }
    public static func - (lhs: Self, rhs: Swift.Duration) -> Self { subtract(duration: rhs, from: lhs) }
    public static func - (lhs: Self, rhs: Self) -> Swift.Duration { duration(from: rhs, to: lhs) }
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
        let length = Int64(Time.Conversion.Seconds.day)
        let split: (quotient: Int64, remainder: Int64)
        do { split = try Division.euclidean(seconds, by: length) } catch {
            preconditionFailure("Uniform-day division has a positive, representable divisor")
        }
        let start = seconds.subtractingReportingOverflow(split.remainder)
        let end = start.partialValue.addingReportingOverflow(length)
        precondition(!start.overflow && !end.overflow, "The day of an instant requires representable bounds")
        return Time.Instant(secondsSinceUnixEpoch: start.partialValue)..<Time.Instant(secondsSinceUnixEpoch: end.partialValue)
    }
}

extension Time.Instant {
    public func floored<Unit: Time.Unit>(to _: Unit.Type) -> Time.Instant {
        do throws(Time.Instant.Error) {
            let start: Time.Nanosecond
            do throws(Time.Conversion.Error) {
                let elapsed = try Time.Epoch.Unix.displacement(to: self).converted(to: Unit.self)
                start = try Unit(Rational(elapsed.value.floor)).converted(to: Time.Nanosecond.self)
            } catch { throw .conversion(error) }
            return try Time.Epoch.Unix.instant(after: start)
        } catch {
            preconditionFailure("The unit boundary before an instant requires a representable instant")
        }
    }

    public func ceiled<Unit: Time.Unit>(to _: Unit.Type, after delay: Swift.Duration = .zero) -> Time.Instant {
        let sum = coordinate.offset.attoseconds.addingReportingOverflow(delay.attoseconds)
        let end = sum.overflow ? (delay.attoseconds < 0 ? Int128.min : Int128.max) : sum.partialValue
        let boundary: Time.Nanosecond
        do throws(Time.Conversion.Error) {
            let elapsed = try Time.Attosecond(end).converted(to: Unit.self)
            boundary = try Unit(Rational(elapsed.value.ceiling)).converted(to: Time.Nanosecond.self)
        } catch {
            preconditionFailure("A temporal unit converts to and from attoseconds")
        }
        let nanoseconds: Int128
        do throws(Rational.Error) {
            nanoseconds = try Rational(boundary.value.ceiling).integer(as: Int128.self)
        } catch {
            nanoseconds = end < 0 ? .min : .max
        }
        let split = nanoseconds.quotientAndRemainder(dividingBy: 1_000_000_000)
        let seconds = split.remainder < 0 ? split.quotient - 1 : split.quotient
        guard let representable = Int64(exactly: seconds) else {
            return Time.Instant(secondsSinceUnixEpoch: Int64(clamping: seconds))
        }
        return Time.Instant(
            _unchecked: (),
            secondsSinceUnixEpoch: representable,
            nanosecondFraction: Int32(split.remainder < 0 ? split.remainder + 1_000_000_000 : split.remainder)
        )
    }
}
