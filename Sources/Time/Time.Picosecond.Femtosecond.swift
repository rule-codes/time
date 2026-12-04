public import Cardinal

extension Time.Picosecond {

    public struct Femtosecond {

        public let value: Int

        public init(_ value: Cardinal) throws(Time.Picosecond.Femtosecond.Error) {
            guard value <= 999 else {
                throw Error.invalidFemtosecond(Int(clamping: value))
            }
            self.value = Int(bitPattern: value)
        }
    }
}

extension Time.Picosecond.Femtosecond {

    @_spi(Internal)
    public init(unchecked value: Cardinal) {
        self.value = Int(bitPattern: value)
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
