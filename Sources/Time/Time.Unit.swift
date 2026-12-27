public import Cardinal
public import Difference
internal import Polarity
public import Ratio
public import Rational
public import Tagged

extension Time {
    public protocol Unit {
        static var seconds: Ratio<Self, Time.Second> { get }
        var value: Rational { get }
        init(_ value: Rational)
    }

    public typealias Quantity<Unit: Time.Unit> = Unit
    public typealias Count<Unit> = Tagged<Unit, Cardinal>
    public typealias Offset<Unit> = Tagged<Unit, Difference>

}

extension Time.Unit {
    public init(_ value: Int128) { self.init(Rational(value)) }

    public static var zero: Self { Self(Rational.zero) }

    public func converted<To: Time.Unit>(to: To.Type) throws(Time.Conversion.Error) -> To {
        try Time.Conversion.quantity(self, to: to)
    }

    public static prefix func - (value: Self) -> Self { Self(-value.value) }

    public static func + (lhs: Self, rhs: Self) throws(Rational.Error) -> Self {
        Self(lhs.value.adding(rhs.value))
    }

    public static func - (lhs: Self, rhs: Self) throws(Rational.Error) -> Self {
        Self(lhs.value.subtracting(rhs.value))
    }

    public static func count(_ value: Cardinal) -> Time.Count<Self> {
        Time.Count<Self>(value)
    }

    public static func offset(_ value: Difference) -> Time.Offset<Self> {
        Time.Offset<Self>(value)
    }
}

extension Time.Conversion {
    public static func ratio<From: Time.Unit, To: Time.Unit>(
        from: From.Type,
        to: To.Type
    ) throws(Time.Conversion.Error) -> Ratio<From, To> {
        let source = From.seconds
        guard source.polarity != nil else { throw .zeroFactor }
        let inverse: Ratio<Time.Second, To>
        do throws(Ratio<To, Time.Second>.Error) {
            inverse = try To.seconds.inverted()
        } catch { throw .zeroFactor }
        guard source.polarity == .positive && inverse.polarity == .positive else {
            throw .negativeFactor
        }
        return Ratio(source.value * inverse.value)
    }

    public static func quantity<From: Time.Unit, To: Time.Unit>(
        _ value: Time.Quantity<From>,
        to: To.Type
    ) throws(Time.Conversion.Error) -> Time.Quantity<To> {
        To(try ratio(from: From.self, to: To.self).value * value.value)
    }

    public static func count<From: Time.Unit, To: Time.Unit>(
        _ value: Time.Count<From>,
        to: To.Type
    ) throws(Time.Conversion.Error) -> Time.Count<To> {
        let factor = try ratio(from: From.self, to: To.self)
        do throws(Ratio<From, To>.Error) {
            return try factor.applying(to: value)
        } catch { throw Error(error) }
    }

    public static func offset<From: Time.Unit, To: Time.Unit>(
        _ value: Time.Offset<From>,
        to: To.Type
    ) throws(Time.Conversion.Error) -> Time.Offset<To> {
        let factor = try ratio(from: From.self, to: To.self)
        do throws(Ratio<From, To>.Error) {
            return try factor.applying(to: value)
        } catch { throw Error(error) }
    }
}

extension Time.Conversion {
    internal static func scale<Unit>(perSecond count: UInt128) -> Ratio<Unit, Time.Second> {
        do throws(Ratio<Unit, Time.Second>.Error) {
            return try Ratio(numerator: 1, denominator: count)
        } catch { preconditionFailure("A second holds at least one of the unit") }
    }
}

extension Time.Unit {
    public static func < (lhs: Self, rhs: Self) -> Bool { lhs.value < rhs.value }
}
