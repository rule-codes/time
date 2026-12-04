extension Time.Attosecond {

    public struct Zeptosecond {

        public let value: Int

        public init<Value: BinaryInteger>(_ value: Value) throws(Time.Attosecond.Zeptosecond.Error) {
            guard value >= 0 && value <= 999 else {
                throw Error.invalidZeptosecond(Int(clamping: value))
            }
            self.value = Int(value)
        }
    }
}

extension Time.Attosecond.Zeptosecond {

    @_spi(Internal)
    public init<Value: BinaryInteger>(unchecked value: Value) {
        self.value = Int(value)
    }
}

extension Time.Attosecond.Zeptosecond {

    public static func < (lhs: Time.Attosecond.Zeptosecond, rhs: Time.Attosecond.Zeptosecond) -> Bool {
        lhs.value < rhs.value
    }
}

extension Time.Attosecond.Zeptosecond {

    public static let zero = Time.Attosecond.Zeptosecond(unchecked: 0)
}

extension Time.Attosecond.Zeptosecond: Swift.Sendable {}

extension Time.Attosecond.Zeptosecond: Swift.Equatable {}

extension Time.Attosecond.Zeptosecond: Swift.Hashable {}

extension Time.Attosecond.Zeptosecond: Swift.Comparable {}
