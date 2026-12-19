extension Time.Epoch {
    public enum Windows {}
}

extension Time.Epoch.Windows: Time.Epoch.`Protocol` {
    public static var instant: Time.Instant { Time.Instant(secondsSinceUnixEpoch: -11_644_473_600) }
}
