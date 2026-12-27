public import Ratio

extension Time.Minute: Time.Unit {
    public static let seconds = Ratio<Time.Minute, Time.Second>(Time.Conversion.Seconds.minute)
}
