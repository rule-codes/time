public import Cardinal

extension Time.Minute {

    public struct Second {

        public let value: Int

        public init(_ value: Cardinal) throws(Time.Minute.Second.Error) {
            guard value <= 59 else {
                throw Error.invalidSecond(Int(clamping: value))
            }
            self.value = Int(bitPattern: value)
        }
    }
}

extension Time.Minute.Second {

    @_spi(Internal)
    public init(unchecked value: Cardinal) {
        self.value = Int(bitPattern: value)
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
