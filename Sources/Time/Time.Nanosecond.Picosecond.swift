public import Cardinal

extension Time.Nanosecond {

    public struct Picosecond {

        public let value: Int

        public init(_ value: Cardinal) throws(Time.Nanosecond.Picosecond.Error) {
            guard value <= 999 else {
                throw Error.invalidPicosecond(Int(clamping: value))
            }
            self.value = Int(bitPattern: value)
        }
    }
}

extension Time.Nanosecond.Picosecond {

    @_spi(Internal)
    public init(unchecked value: Cardinal) {
        self.value = Int(bitPattern: value)
    }
}

extension Time.Nanosecond.Picosecond {

    public static func < (lhs: Time.Nanosecond.Picosecond, rhs: Time.Nanosecond.Picosecond) -> Bool {
        lhs.value < rhs.value
    }
}

extension Time.Nanosecond.Picosecond {

    public static let zero = Time.Nanosecond.Picosecond(unchecked: 0)
}

extension Time.Nanosecond.Picosecond: Swift.Sendable {}

extension Time.Nanosecond.Picosecond: Swift.Equatable {}

extension Time.Nanosecond.Picosecond: Swift.Hashable {}

extension Time.Nanosecond.Picosecond: Swift.Comparable {}
