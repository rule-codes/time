extension Time.Epoch {
    public enum NTP {}
}

extension Time.Epoch.NTP: Time.Epoch.`Protocol` {
    public static var instant: Time.Instant { Time.Instant(secondsSinceUnixEpoch: -2_208_988_800) }
}
