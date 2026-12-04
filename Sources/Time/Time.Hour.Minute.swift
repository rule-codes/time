public import Cardinal

extension Time.Hour {

    public struct Minute {

        public let value: Int

        public init(_ value: Cardinal) throws(Time.Hour.Minute.Error) {
            guard value <= 59 else {
                throw Error.invalidMinute(Int(clamping: value))
            }
            self.value = Int(bitPattern: value)
        }
    }
}

extension Time.Hour.Minute {

    @_spi(Internal)
    public init(unchecked value: Cardinal) {
        self.value = Int(bitPattern: value)
    }
}

extension Time.Hour.Minute {

    public static func < (lhs: Time.Hour.Minute, rhs: Time.Hour.Minute) -> Bool {
        lhs.value < rhs.value
    }
}

extension Time.Hour.Minute {

    public static let zero = Time.Hour.Minute(unchecked: 0)
}

extension Time.Hour.Minute: Swift.Sendable {}

extension Time.Hour.Minute: Swift.Equatable {}

extension Time.Hour.Minute: Swift.Hashable {}

extension Time.Hour.Minute: Swift.Comparable {}
