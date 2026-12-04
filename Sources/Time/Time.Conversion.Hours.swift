extension Time.Conversion {
    /// The number of hours in one day: `Time.Conversion.Hours.day` is 24.
    public enum Hours {}
}

extension Time.Conversion.Hours {
    public static var day: Int { Time.Conversion.Seconds.day / Time.Conversion.Seconds.hour }
}

extension Time.Conversion {
    @available(*, deprecated, renamed: "Hours.day")
    public static var hoursPerDay: Int { Hours.day }
}
