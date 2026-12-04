extension Time.Millisecond {

    public struct Microsecond {

        public let value: Int

        public init<Value: BinaryInteger>(_ value: Value) throws(Time.Millisecond.Microsecond.Error) {
            guard value >= 0 && value <= 999 else {
                throw Error.invalidMicrosecond(Int(clamping: value))
            }
            self.value = Int(value)
        }
    }
}

extension Time.Millisecond.Microsecond {

    @_spi(Internal)
    public init<Value: BinaryInteger>(unchecked value: Value) {
        self.value = Int(value)
    }
}

extension Time.Millisecond.Microsecond {

    public static func < (lhs: Time.Millisecond.Microsecond, rhs: Time.Millisecond.Microsecond) -> Bool {
        lhs.value < rhs.value
    }
}

extension Time.Millisecond.Microsecond {

    public static let zero = Time.Millisecond.Microsecond(unchecked: 0)
}

extension Time.Millisecond.Microsecond: Swift.Sendable {}

extension Time.Millisecond.Microsecond: Swift.Equatable {}

extension Time.Millisecond.Microsecond: Swift.Hashable {}

extension Time.Millisecond.Microsecond: Swift.Comparable {}
