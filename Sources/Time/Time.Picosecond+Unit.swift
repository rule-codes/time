public import Ratio

extension Time.Picosecond: Time.Unit {
    public static let seconds: Ratio<Time.Picosecond, Time.Second> = Time.Conversion.scale(perSecond: 1_000_000_000_000)
}
