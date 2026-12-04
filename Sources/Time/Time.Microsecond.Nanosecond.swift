public import Cardinal

extension Time.Microsecond {

    public struct Nanosecond {

        public let value: Int

        public init(_ value: Cardinal) throws(Time.Microsecond.Nanosecond.Error) {
            guard value <= 999 else {
                throw Error.invalidNanosecond(Int(clamping: value))
            }
            self.value = Int(bitPattern: value)
        }
    }
}

extension Time.Microsecond.Nanosecond {

    @_spi(Internal)
    public init(unchecked value: Cardinal) {
        self.value = Int(bitPattern: value)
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
