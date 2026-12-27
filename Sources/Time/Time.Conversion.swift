internal import Cardinal
public import Tagged

extension Time {
    public enum Conversion {}
}

extension Time.Conversion {
    public static func seconds(
        hour: Time.Day.Hour,
        minute: Time.Hour.Minute,
        second: Time.Minute.Second
    ) -> Time.Count<Time.Second> {
        let seconds = hour.value &* Seconds.hour &+ minute.value &* Seconds.minute &+ second.value
        return Time.Second.count(Cardinal(UInt(bitPattern: seconds)))
    }

    public static func components(
        fromSeconds seconds: Int64
    ) -> (
        days: Int64, hour: Time.Day.Hour, minute: Time.Hour.Minute, second: Time.Minute.Second
    ) {
        let split = split(seconds)
        let clock = Int(split.clock)
        return (
            split.days,
            Time.Day.Hour(unchecked: Cardinal(UInt(bitPattern: clock / Seconds.hour))),
            Time.Hour.Minute(unchecked: Cardinal(UInt(bitPattern: clock % Seconds.hour / Seconds.minute))),
            Time.Minute.Second(unchecked: Cardinal(UInt(bitPattern: clock % Seconds.minute)))
        )
    }

    internal static func split(_ seconds: Int64) -> (days: Int64, clock: Int64) {
        let length = Int64(Seconds.day)
        let (days, remainder) = (seconds / length, seconds % length)
        return remainder < 0 ? (days &- 1, remainder + length) : (days, remainder)
    }
}
