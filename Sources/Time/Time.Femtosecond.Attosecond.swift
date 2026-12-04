extension Time.Femtosecond {

    public struct Attosecond {

        public let value: Int

        public init<Value: BinaryInteger>(_ value: Value) throws(Time.Femtosecond.Attosecond.Error) {
            guard value >= 0 && value <= 999 else {
                throw Error.invalidAttosecond(Int(clamping: value))
            }
            self.value = Int(value)
        }
    }
}

extension Time.Femtosecond.Attosecond {

    @_spi(Internal)
    public init<Value: BinaryInteger>(unchecked value: Value) {
        self.value = Int(value)
    }
}

extension Time.Femtosecond.Attosecond {

    public static func < (lhs: Time.Femtosecond.Attosecond, rhs: Time.Femtosecond.Attosecond) -> Bool {
        lhs.value < rhs.value
    }
}

extension Time.Femtosecond.Attosecond {

    public static let zero = Time.Femtosecond.Attosecond(unchecked: 0)
}

extension Time.Femtosecond.Attosecond: Swift.Sendable {}

extension Time.Femtosecond.Attosecond: Swift.Equatable {}

extension Time.Femtosecond.Attosecond: Swift.Hashable {}

extension Time.Femtosecond.Attosecond: Swift.Comparable {}
