public import Rational

extension Time {
    public struct Nanosecond {
        public let value: Rational

        public init(_ value: Rational) { self.value = value }
    }
}

extension Time.Nanosecond: Swift.Equatable {}

extension Time.Nanosecond: Swift.Hashable {}

extension Time.Nanosecond: Swift.Sendable {}

#if !hasFeature(Embedded)
    extension Time.Nanosecond: Swift.Codable {
        public init(from decoder: any Decoder) throws {
            self.init(try Rational(from: decoder))
        }

        public func encode(to encoder: any Encoder) throws {
            try value.encode(to: encoder)
        }
    }
#endif

extension Time.Nanosecond: Swift.Comparable {}
