public import Ratio

extension Time.Picosecond: Time.Unit {
    public static let seconds: Ratio<Time.Picosecond, Time.Second> = {
        do {
            let nanoseconds: Ratio<Time.Picosecond, Time.Nanosecond> = Time.Conversion.scale(numerator: 1, denominator: 1000)
            return try nanoseconds.composed(with: Time.Nanosecond.seconds)
        } catch { preconditionFailure("The temporal unit scale is representable") }
    }()
}
