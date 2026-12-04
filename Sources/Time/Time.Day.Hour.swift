extension Time.Day {

    public struct Hour {

        public let value: Int

        public init<Value: BinaryInteger>(_ value: Value) throws(Time.Day.Hour.Error) {
            guard value >= 0 && value <= 23 else {
                throw Error.invalidHour(Int(clamping: value))
            }
            self.value = Int(value)
        }
    }
}

extension Time.Day.Hour {

    @_spi(Internal)
    public init<Value: BinaryInteger>(unchecked value: Value) {
        self.value = Int(value)
    }
}

extension Time.Day.Hour {

    public static func < (lhs: Time.Day.Hour, rhs: Time.Day.Hour) -> Bool {
        lhs.value < rhs.value
    }
}

extension Time.Day.Hour {

    public static let zero = Time.Day.Hour(unchecked: 0)
}

extension Time.Day.Hour: Swift.Sendable {}

extension Time.Day.Hour: Swift.Equatable {}

extension Time.Day.Hour: Swift.Hashable {}

extension Time.Day.Hour: Swift.Comparable {}
