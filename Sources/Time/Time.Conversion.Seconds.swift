extension Time.Conversion {
    public enum Seconds {}
}

extension Time.Conversion.Seconds {
    public static var minute: Int { 60 }
    public static var hour: Int { 3_600 }
    public static var day: Int { 86_400 }
}
