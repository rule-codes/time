internal import Cardinal
internal import Division
import Ratio
public import Tagged

extension Time {
    public enum Conversion {}
}

extension Time.Conversion {
    /// The seconds since midnight of a time of day.
    public static func seconds(
        hour: Time.Day.Hour,
        minute: Time.Hour.Minute,
        second: Time.Minute.Second
    ) -> Time.Count<Time.Second> {
        let seconds = hour.value * Seconds.hour + minute.value * Seconds.minute + second.value
        return Time.Second.count(Cardinal(UInt(seconds)))
    }

    public static func components<Value: BinaryInteger>(
        fromSeconds seconds: Value
    ) -> (
        days: Int, hour: Time.Day.Hour, minute: Time.Hour.Minute, second: Time.Minute.Second
    ) {
        let split: (quotient: Int, remainder: Int)
        do { split = try Division.euclidean(Int(seconds), by: Seconds.day) } catch {
            preconditionFailure("Uniform-day division has a positive, representable divisor")
        }
        let days = split.quotient
        let clock = split.remainder
        return (
            days,
            Time.Day.Hour(unchecked: Cardinal(UInt(clock / Seconds.hour))),
            Time.Hour.Minute(unchecked: Cardinal(UInt((clock % Seconds.hour) / Seconds.minute))),
            Time.Minute.Second(unchecked: Cardinal(UInt(clock % Seconds.minute)))
        )
    }
}

extension Time.Conversion {
    internal static func constant<Unit: Time.Unit>(_ unit: Unit.Type) -> Int {
        do { return Int(try unit.seconds.applying(to: 1 as Int128)) } catch {
            preconditionFailure("Integral clock-unit scales are representable")
        }
    }
}
