public import Rational

extension Time {
    public struct Second {
        public let value: Rational

        public init(_ value: Rational) { self.value = value }
    }
}

extension Time.Second: Swift.Equatable {}

extension Time.Second: Swift.Hashable {}

extension Time.Second: Swift.Sendable {}

#if !hasFeature(Embedded)
    extension Time.Second: Swift.Codable {
        public init(from decoder: any Decoder) throws {
            self.init(try Rational(from: decoder))
        }

        public func encode(to encoder: any Encoder) throws {
            try value.encode(to: encoder)
        }
    }
#endif

extension Time.Second: Swift.Comparable {}
