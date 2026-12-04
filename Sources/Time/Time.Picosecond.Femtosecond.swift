extension Time.Picosecond {

    public struct Femtosecond {

        public let value: Int

        public init<Value: BinaryInteger>(_ value: Value) throws(Time.Picosecond.Femtosecond.Error) {
            guard value >= 0 && value <= 999 else {
                throw Error.invalidFemtosecond(Int(clamping: value))
            }
            self.value = Int(value)
        }
    }
}

extension Time.Picosecond.Femtosecond {

    @_spi(Internal)
    public init<Value: BinaryInteger>(unchecked value: Value) {
        self.value = Int(value)
    }
}

extension Time.Picosecond.Femtosecond {

    public static func < (lhs: Time.Picosecond.Femtosecond, rhs: Time.Picosecond.Femtosecond) -> Bool {
        lhs.value < rhs.value
    }
}

extension Time.Picosecond.Femtosecond {

    public static let zero = Time.Picosecond.Femtosecond(unchecked: 0)
}

extension Time.Picosecond.Femtosecond: Swift.Sendable {}

extension Time.Picosecond.Femtosecond: Swift.Equatable {}

extension Time.Picosecond.Femtosecond: Swift.Hashable {}

extension Time.Picosecond.Femtosecond: Swift.Comparable {}
