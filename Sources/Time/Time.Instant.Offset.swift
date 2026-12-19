extension Time.Instant {
    public struct Offset<Epoch: Time.Epoch.`Protocol`, Unit: Time.Unit> {
        public let value: Int64

        public init(_ value: Int64) {
            self.value = value
        }
    }
}

extension Time.Instant.Offset {
    public init(_ instant: Time.Instant) throws(Time.Instant.Error) {
        let displacement = Epoch.displacement(to: instant)
        let units: Unit
        do throws(Time.Conversion.Error) {
            units = try Time.Conversion.quantity(displacement, to: Unit.self)
        } catch { throw .conversion(error) }
        guard let value = units.value.floor.exactly(Int64.self) else { throw .overflow }
        self.init(value)
    }
}

extension Time.Instant {
    public init<Epoch, Unit>(_ offset: Time.Instant.Offset<Epoch, Unit>) throws(Time.Instant.Error) {
        self = try Epoch.instant(after: Unit(Int128(offset.value)))
    }
}

extension Time.Instant.Offset: Swift.Sendable {}

extension Time.Instant.Offset: Swift.Equatable {}

extension Time.Instant.Offset: Swift.Hashable {}

extension Time.Instant.Offset: Swift.Comparable {
    public static func < (lhs: Self, rhs: Self) -> Bool { lhs.value < rhs.value }
}
