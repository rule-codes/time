extension Time.Conversion {
    public enum Hours {}
}

extension Time.Conversion.Hours {
    public static var day: Int { Time.Conversion.Seconds.day / Time.Conversion.Seconds.hour }
}

extension Time.Conversion {
    @available(*, deprecated, renamed: "Hours.day")
    public static var hoursPerDay: Int { Hours.day }
}
