public import Rational

extension Time {
    public struct Day {
        public let value: Rational

        public init(_ value: Rational) { self.value = value }
    }
}

extension Time.Day: Swift.Equatable {}

extension Time.Day: Swift.Hashable {}

extension Time.Day: Swift.Sendable {}

#if !hasFeature(Embedded)
    extension Time.Day: Swift.Codable {
        public init(from decoder: any Decoder) throws {
            self.init(try Rational(from: decoder))
        }

        public func encode(to encoder: any Encoder) throws {
            try value.encode(to: encoder)
        }
    }
#endif

extension Time.Day: Swift.Comparable {}
