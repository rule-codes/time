public import Rational

extension Time {
    public struct Minute {
        public let value: Rational

        public init(_ value: Rational) { self.value = value }
    }
}

extension Time.Minute: Swift.Equatable {}

extension Time.Minute: Swift.Hashable {}

extension Time.Minute: Swift.Sendable {}

#if !hasFeature(Embedded)
    extension Time.Minute: Swift.Codable {
        public init(from decoder: any Decoder) throws {
            self.init(try Rational(from: decoder))
        }

        public func encode(to encoder: any Encoder) throws {
            try value.encode(to: encoder)
        }
    }
#endif

extension Time.Minute: Swift.Comparable {}
