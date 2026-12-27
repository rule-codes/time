internal import Cardinal
public import Coordinate
public import Tagged

public enum Time {}

extension Time {
    public static func nanoseconds(
        millisecond: Time.Second.Millisecond,
        microsecond: Time.Millisecond.Microsecond,
        nanosecond: Time.Microsecond.Nanosecond
    ) -> Time.Count<Time.Nanosecond> {
        let nanoseconds = millisecond.value &* 1_000_000 &+ microsecond.value &* 1_000 &+ nanosecond.value
        return Time.Nanosecond.count(Cardinal(UInt(bitPattern: nanoseconds)))
    }
}

extension Time {
    public typealias Coordinate = Tagged<Time, Coordinate::Coordinate<1, Swift.Duration>>
}

extension Time {
    public typealias Timezone = Zone
}
