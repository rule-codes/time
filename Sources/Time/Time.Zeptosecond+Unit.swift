public import Ratio

extension Time.Zeptosecond: Time.Unit {
    public static let seconds: Ratio<Time.Zeptosecond, Time.Second> = Time.Conversion.scale(perSecond: 1_000_000_000_000_000_000_000)
}
