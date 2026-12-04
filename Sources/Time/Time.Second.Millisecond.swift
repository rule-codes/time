extension Time.Second {

    public struct Millisecond {

        public let value: Int

        public init<Value: BinaryInteger>(_ value: Value) throws(Time.Second.Millisecond.Error) {
            guard value >= 0 && value <= 999 else {
                throw Error.invalidMillisecond(Int(clamping: value))
            }
            self.value = Int(value)
        }
    }
}

extension Time.Second.Millisecond {

    @_spi(Internal)
    public init<Value: BinaryInteger>(unchecked value: Value) {
        self.value = Int(value)
    }
}

extension Time.Second.Millisecond {

    public static func < (lhs: Time.Second.Millisecond, rhs: Time.Second.Millisecond) -> Bool {
        lhs.value < rhs.value
    }
}

extension Time.Second.Millisecond {

    public static let zero = Time.Second.Millisecond(unchecked: 0)
}

extension Time.Second.Millisecond: Swift.Sendable {}

extension Time.Second.Millisecond: Swift.Equatable {}

extension Time.Second.Millisecond: Swift.Hashable {}

extension Time.Second.Millisecond: Swift.Comparable {}
