public import Ratio

extension Time.Hour: Time.Unit {
    public static let seconds = Ratio<Time.Hour, Time.Second>(Time.Conversion.Seconds.hour)
}
