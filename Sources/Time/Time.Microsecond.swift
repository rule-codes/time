public import Rational

extension Time {
    public struct Microsecond {
        public let value: Rational

        public init(_ value: Rational) { self.value = value }
    }
}

extension Time.Microsecond: Swift.Equatable {}

extension Time.Microsecond: Swift.Hashable {}

extension Time.Microsecond: Swift.Sendable {}

#if !hasFeature(Embedded)
    extension Time.Microsecond: Swift.Codable {
        public init(from decoder: any Decoder) throws {
            self.init(try Rational(from: decoder))
        }

        public func encode(to encoder: any Encoder) throws {
            try value.encode(to: encoder)
        }
    }
#endif

extension Time.Microsecond: Swift.Comparable {}
