public import Ratio

extension Time.Femtosecond: Time.Unit {
    public static let seconds: Ratio<Time.Femtosecond, Time.Second> = Time.Conversion.scale(perSecond: 1_000_000_000_000_000)
}
