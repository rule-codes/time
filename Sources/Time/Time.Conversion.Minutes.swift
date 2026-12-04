extension Time.Conversion {
    /// The number of minutes in one hour: `Time.Conversion.Minutes.hour` is 60.
    public enum Minutes {}
}

extension Time.Conversion.Minutes {
    public static var hour: Int { Time.Conversion.Seconds.hour / Time.Conversion.Seconds.minute }
}

extension Time.Conversion {
    @available(*, deprecated, renamed: "Minutes.hour")
    public static var minutesPerHour: Int { Minutes.hour }
}
