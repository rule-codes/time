extension Time.Conversion {
    public enum Hours {}
}

extension Time.Conversion.Hours {
    public static var day: Int { Time.Conversion.Seconds.day / Time.Conversion.Seconds.hour }
}
