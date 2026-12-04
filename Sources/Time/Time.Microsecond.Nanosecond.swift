extension Time.Microsecond {

    public struct Nanosecond {

        public let value: Int

        public init<Value: BinaryInteger>(_ value: Value) throws(Time.Microsecond.Nanosecond.Error) {
            guard value >= 0 && value <= 999 else {
                throw Error.invalidNanosecond(Int(clamping: value))
            }
            self.value = Int(value)
        }
    }
}

extension Time.Microsecond.Nanosecond {

    @_spi(Internal)
    public init<Value: BinaryInteger>(unchecked value: Value) {
        self.value = Int(value)
    }
}

extension Time.Microsecond.Nanosecond {

    public static func < (lhs: Time.Microsecond.Nanosecond, rhs: Time.Microsecond.Nanosecond) -> Bool {
        lhs.value < rhs.value
    }
}

extension Time.Microsecond.Nanosecond {

    public static let zero = Time.Microsecond.Nanosecond(unchecked: 0)
}

extension Time.Microsecond.Nanosecond: Swift.Sendable {}

extension Time.Microsecond.Nanosecond: Swift.Equatable {}

extension Time.Microsecond.Nanosecond: Swift.Hashable {}

extension Time.Microsecond.Nanosecond: Swift.Comparable {}
