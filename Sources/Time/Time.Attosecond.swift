public import Rational

extension Time {
    public struct Attosecond {
        public let value: Rational

        public init(_ value: Rational) { self.value = value }
    }
}

extension Time.Attosecond: Swift.Equatable {}

extension Time.Attosecond: Swift.Hashable {}

extension Time.Attosecond: Swift.Sendable {}

#if !hasFeature(Embedded)
    extension Time.Attosecond: Swift.Codable {
        public init(from decoder: any Decoder) throws {
            self.init(try Rational(from: decoder))
        }

        public func encode(to encoder: any Encoder) throws {
            try value.encode(to: encoder)
        }
    }
#endif

extension Time.Attosecond: Swift.Comparable {}
