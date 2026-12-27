public import Ratio

extension Time.Millisecond: Time.Unit {
    public static let seconds: Ratio<Time.Millisecond, Time.Second> = Time.Conversion.scale(perSecond: 1_000)
}
