extension Time.Instant {
    public struct Offset<Epoch: Time.Epoch.`Protocol`, Unit: Time.Unit> {
        public let instant: Time.Instant

        public init(_ instant: Time.Instant) {
            self.instant = instant
        }
    }
}

extension Time.Instant.Offset {
    public init(_ value: Int64) throws(Time.Instant.Error) {
        self.init(try Epoch.instant(after: Unit(Int128(value))))
    }

    public var value: Int64 {
        get throws(Time.Instant.Error) {
            let units: Unit
            do throws(Time.Conversion.Error) {
                units = try Time.Conversion.quantity(Epoch.displacement(to: instant), to: Unit.self)
            } catch { throw .conversion(error) }
            guard let value = units.value.floor.exactly(Int64.self) else { throw .overflow }
            return value
        }
    }
}

extension Time.Instant.Offset: Swift.Sendable {}

extension Time.Instant.Offset: Swift.Equatable {}

extension Time.Instant.Offset: Swift.Hashable {}

extension Time.Instant.Offset: Swift.Comparable {
    public static func < (lhs: Self, rhs: Self) -> Bool { lhs.instant < rhs.instant }
}
