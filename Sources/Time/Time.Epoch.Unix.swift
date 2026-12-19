extension Time.Epoch {
    public enum Unix {}
}

extension Time.Epoch.Unix: Time.Epoch.`Protocol` {
    public static var instant: Time.Instant { Time.Instant(secondsSinceUnixEpoch: 0) }
}
