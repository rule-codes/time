public import Rational

extension Time {
    public struct Millisecond {
        public let value: Rational

        public init(_ value: Rational) { self.value = value }
    }
}

extension Time.Millisecond: Swift.Equatable {}

extension Time.Millisecond: Swift.Hashable {}

extension Time.Millisecond: Swift.Sendable {}

#if !hasFeature(Embedded)
    extension Time.Millisecond: Swift.Codable {
        public init(from decoder: any Decoder) throws {
            self.init(try Rational(from: decoder))
        }

        public func encode(to encoder: any Encoder) throws {
            try value.encode(to: encoder)
        }
    }
#endif

extension Time.Millisecond: Swift.Comparable {}
