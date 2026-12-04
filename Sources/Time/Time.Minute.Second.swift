extension Time.Minute {

    public struct Second {

        public let value: Int

        public init<Value: BinaryInteger>(_ value: Value) throws(Time.Minute.Second.Error) {
            guard value >= 0 && value <= 59 else {
                throw Error.invalidSecond(Int(clamping: value))
            }
            self.value = Int(value)
        }
    }
}

extension Time.Minute.Second {

    @_spi(Internal)
    public init<Value: BinaryInteger>(unchecked value: Value) {
        self.value = Int(value)
    }
}

extension Time.Minute.Second {

    public static func < (lhs: Time.Minute.Second, rhs: Time.Minute.Second) -> Bool {
        lhs.value < rhs.value
    }
}

extension Time.Minute.Second {

    public static let zero = Time.Minute.Second(unchecked: 0)
}

extension Time.Minute.Second: Swift.Sendable {}

extension Time.Minute.Second: Swift.Equatable {}

extension Time.Minute.Second: Swift.Hashable {}

extension Time.Minute.Second: Swift.Comparable {}
