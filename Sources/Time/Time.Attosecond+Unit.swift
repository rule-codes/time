public import Ratio

extension Time.Attosecond: Time.Unit {
    public static let seconds: Ratio<Time.Attosecond, Time.Second> = Time.Conversion.scale(perSecond: 1_000_000_000_000_000_000)
}
