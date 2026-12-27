internal import Cardinal
public import Difference
internal import Magnitude
internal import Polarity
internal import Tagged

extension Time {
    public struct Zone {
        public let offset: Time.Offset<Time.Second>

        public init(offset: Time.Offset<Time.Second>) {
            self.offset = offset
        }
    }
}

extension Time.Zone: Swift.Equatable {}
extension Time.Zone: Swift.Hashable {}
extension Time.Zone: Swift.Sendable {}
extension Time.Zone: Swift.CustomStringConvertible {}

#if !hasFeature(Embedded)
    extension Time.Zone: Swift.Codable {}
#endif

extension Time.Zone {
    public init(by displacement: Time.Offset<Time.Second>) {
        self.init(offset: displacement)
    }

    public init<Hours: BinaryInteger, Minutes: BinaryInteger>(
        hours: Hours,
        minutes: Minutes
    ) throws(Difference.Error) {
        self = try Self.hours(hours, minutes: minutes)
    }

    public init<Hours: BinaryInteger>(hours: Hours) throws(Difference.Error) {
        self = try Self.hours(hours)
    }

    public init(seconds: Difference) {
        self = Self.seconds(seconds)
    }

    @_disfavoredOverload
    public init<Seconds: BinaryInteger>(seconds: Seconds) throws(Difference.Error) {
        self = try Self.seconds(seconds)
    }
}

extension Time.Zone {
    public static var identity: Self { Self(offset: Time.Second.offset(.zero)) }

    public func inverted() -> Self {
        Self(offset: Time.Second.offset(-offset.underlying))
    }

    public func composed(with next: Self) throws(Difference.Error) -> Self {
        Self(offset: Time.Second.offset(try offset.underlying.add.exact(next.offset.underlying)))
    }

    public static var utc: Self { .identity }

    public static func seconds(_ seconds: Difference) -> Self {
        Self(offset: Time.Second.offset(seconds))
    }

    @_disfavoredOverload
    public static func seconds<Seconds: BinaryInteger>(_ seconds: Seconds) throws(Difference.Error) -> Self {
        guard let magnitude = UInt(exactly: seconds.magnitude) else { throw .overflow }
        return .seconds(
            Difference(
                polarity: seconds < 0 ? .negative : .positive,
                magnitude: Difference.Magnitude(Cardinal(magnitude))
            )
        )
    }

    public static func hours<Hours: BinaryInteger>(_ hours: Hours) throws(Difference.Error) -> Self {
        try .hours(hours, minutes: 0 as Int)
    }

    public static func hours<Hours: BinaryInteger, Minutes: BinaryInteger>(
        _ hours: Hours,
        minutes: Minutes
    ) throws(Difference.Error) -> Self {
        guard let hours = Int64(exactly: hours), let minutes = Int64(exactly: minutes) else { throw .overflow }
        let value =
            Int128(hours) * Int128(Time.Conversion.Seconds.hour)
            + (hours < 0 ? -1 : 1) * Int128(minutes) * Int128(Time.Conversion.Seconds.minute)
        guard let magnitude = UInt(exactly: value.magnitude) else { throw .overflow }
        return .seconds(
            Difference(
                polarity: value < 0 ? .negative : .positive,
                magnitude: Difference.Magnitude(Cardinal(magnitude))
            )
        )
    }

    public var isUTC: Bool { offset.underlying == .zero }

    public var hours: Int {
        let value = offset.underlying
        let magnitude = UInt(value.magnitude.value) / UInt(Time.Conversion.Seconds.hour)
        return value.polarity == .negative ? -Int(magnitude) : Int(magnitude)
    }

    public var minutes: Int {
        Int(
            UInt(offset.underlying.magnitude.value) % UInt(Time.Conversion.Seconds.hour)
                / UInt(Time.Conversion.Seconds.minute)
        )
    }

    public var description: String {
        let value = offset.underlying
        let magnitude = UInt(value.magnitude.value)
        let hours = magnitude / UInt(Time.Conversion.Seconds.hour)
        let minutes =
            magnitude % UInt(Time.Conversion.Seconds.hour)
            / UInt(Time.Conversion.Seconds.minute)
        let seconds = magnitude % UInt(Time.Conversion.Seconds.minute)
        func padded(_ value: UInt) -> String { value < 10 ? "0\(value)" : "\(value)" }
        let sign = value.polarity == .negative ? "-" : "+"
        let base = "\(sign)\(padded(hours)):\(padded(minutes))"
        return seconds == 0 ? base : "\(base):\(padded(seconds))"
    }
}
