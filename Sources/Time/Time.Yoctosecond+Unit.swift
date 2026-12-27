public import Ratio

extension Time.Yoctosecond: Time.Unit {
    public static let seconds: Ratio<Time.Yoctosecond, Time.Second> = Time.Conversion.scale(perSecond: 1_000_000_000_000_000_000_000_000)
}
