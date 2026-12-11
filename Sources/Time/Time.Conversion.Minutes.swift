extension Time.Conversion {
    public enum Minutes {}
}

extension Time.Conversion.Minutes {
    public static var hour: Int { Time.Conversion.Seconds.hour / Time.Conversion.Seconds.minute }
}

extension Time.Conversion {
    @available(*, deprecated, renamed: "Minutes.hour")
    public static var minutesPerHour: Int { Minutes.hour }
}
