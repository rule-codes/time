public import Cardinal

extension Time.Zeptosecond {

    public struct Yoctosecond {

        public let value: Int

        public init(_ value: Cardinal) throws(Time.Zeptosecond.Yoctosecond.Error) {
            guard value <= 999 else {
                throw Error.invalidYoctosecond(Int(clamping: value))
            }
            self.value = Int(bitPattern: value)
        }
    }
}

extension Time.Zeptosecond.Yoctosecond {

    @_spi(Internal)
    public init(unchecked value: Cardinal) {
        self.value = Int(bitPattern: value)
    }
}

extension Time.Zeptosecond.Yoctosecond {

    public static func < (lhs: Time.Zeptosecond.Yoctosecond, rhs: Time.Zeptosecond.Yoctosecond) -> Bool {
        lhs.value < rhs.value
    }
}

extension Time.Zeptosecond.Yoctosecond {

    public static let zero = Time.Zeptosecond.Yoctosecond(unchecked: 0)
}

extension Time.Zeptosecond.Yoctosecond: Swift.Sendable {}

extension Time.Zeptosecond.Yoctosecond: Swift.Equatable {}

extension Time.Zeptosecond.Yoctosecond: Swift.Hashable {}

extension Time.Zeptosecond.Yoctosecond: Swift.Comparable {}
