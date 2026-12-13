extension Time.Conversion {
    public enum Seconds {}
}

extension Time.Conversion.Seconds {
    public static var minute: Int { Time.Conversion.constant(Time.Minute.self) }
    public static var hour: Int { Time.Conversion.constant(Time.Hour.self) }
    public static var day: Int { Time.Conversion.constant(Time.Day.self) }
}
