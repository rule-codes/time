public import Rational

extension Time {
    public struct Zeptosecond {
        public let value: Rational

        public init(_ value: Rational) { self.value = value }
    }
}

extension Time.Zeptosecond: Swift.Equatable {}

extension Time.Zeptosecond: Swift.Hashable {}

extension Time.Zeptosecond: Swift.Sendable {}

#if !hasFeature(Embedded)
    extension Time.Zeptosecond: Swift.Codable {
        public init(from decoder: any Decoder) throws {
            self.init(try Rational(from: decoder))
        }

        public func encode(to encoder: any Encoder) throws {
            try value.encode(to: encoder)
        }
    }
#endif

extension Time.Zeptosecond: Swift.Comparable {}
