extension Time.Conversion {
    /// The number of hours in one day: `Time.Conversion.Hours.day` is 24.
    public enum Hours {}
}

extension Time.Conversion.Hours {
    public static var day: Int { Time.Conversion.Seconds.day / Time.Conversion.Seconds.hour }
}
