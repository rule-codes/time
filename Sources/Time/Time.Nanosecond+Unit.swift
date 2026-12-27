public import Ratio

extension Time.Nanosecond: Time.Unit {
    public static let seconds: Ratio<Time.Nanosecond, Time.Second> = Time.Conversion.scale(perSecond: 1_000_000_000)
}
