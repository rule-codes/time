extension Time.Conversion {
    public enum Minutes {}
}

extension Time.Conversion.Minutes {
    public static var hour: Int { Time.Conversion.Seconds.hour / Time.Conversion.Seconds.minute }
}
