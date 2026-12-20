extension Time.Conversion {
    public enum Seconds {}
}

extension Time.Conversion.Seconds {
    public static let minute: Int = Time.Conversion.constant(Time.Minute.self)
    public static let hour: Int = Time.Conversion.constant(Time.Hour.self)
    public static let day: Int = Time.Conversion.constant(Time.Day.self)
}
