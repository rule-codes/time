public import Rational
public import Time

extension Time {
    public enum Laws {}
}

extension Time.Laws {
    public static func construction(seconds: Int64, nanoseconds: Int32) -> Bool {
        let instant: Time.Instant
        do throws(Time.Instant.Error) {
            instant = try Time.Instant(secondsSinceUnixEpoch: seconds, nanosecondFraction: nanoseconds)
        } catch {
            return error == .nanosecondOutOfRange(nanoseconds) && !(0..<1_000_000_000).contains(nanoseconds)
        }
        return instant.seconds == seconds
            && instant.nanoseconds == nanoseconds
            && (nanoseconds != 0 || instant == Time.Instant(secondsSinceUnixEpoch: seconds))
    }

    public static func order(_ earlier: Time.Instant, _ later: Time.Instant) -> Bool {
        let parts = (earlier.seconds, earlier.nanoseconds) < (later.seconds, later.nanoseconds)
        return (earlier < later) == parts
            && (earlier == later) == (earlier.seconds == later.seconds && earlier.nanoseconds == later.nanoseconds)
    }

    public static func displacement(from start: Time.Instant, to end: Time.Instant) -> Bool {
        let duration = end - start
        return start + duration == end
            && end - duration == start
            && start.duration(to: end) == duration
            && start.advanced(by: duration) == end
    }

    public static func unit<Unit: Time.Unit>(_: Unit.Type, of value: Rational) -> Bool {
        do throws(Time.Conversion.Error) {
            _ = try Time.Conversion.ratio(from: Unit.self, to: Unit.self)
        } catch { return false }
        return Unit(value).value == value
    }

    public static func epoch<Epoch: Time.Epoch.`Protocol`>(_: Epoch.Type, reaches instant: Time.Instant) -> Bool {
        Epoch.instant == Epoch.instant && Epoch.instant.advanced(by: Epoch.duration(to: instant)) == instant
    }
}
