public import Cardinal

extension Time.Femtosecond {

    public struct Attosecond {

        public let value: Int

        public init(_ value: Cardinal) throws(Time.Femtosecond.Attosecond.Error) {
            guard value <= 999 else {
                throw Error.invalidAttosecond(Int(clamping: value))
            }
            self.value = Int(bitPattern: value)
        }
    }
}

extension Time.Femtosecond.Attosecond {

    @_spi(Internal)
    public init(unchecked value: Cardinal) {
        self.value = Int(bitPattern: value)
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
