public import Ratio

extension Time.Day: Time.Unit {
    public static let seconds = Ratio<Time.Day, Time.Second>(Time.Conversion.Seconds.day)
}
