public import Ratio

extension Time.Microsecond: Time.Unit {
    public static let seconds: Ratio<Time.Microsecond, Time.Second> = Time.Conversion.scale(perSecond: 1_000_000)
}
