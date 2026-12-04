public import Rational

extension Time {
    public struct Femtosecond {
        public let value: Rational

        public init(_ value: Rational) { self.value = value }
    }
}

extension Time.Femtosecond: Swift.Equatable {}

extension Time.Femtosecond: Swift.Hashable {}

extension Time.Femtosecond: Swift.Sendable {}

#if !hasFeature(Embedded)
    extension Time.Femtosecond: Swift.Codable {
        public init(from decoder: any Decoder) throws {
            self.init(try Rational(from: decoder))
        }

        public func encode(to encoder: any Encoder) throws {
            try value.encode(to: encoder)
        }
    }
#endif

extension Time.Femtosecond: Swift.Comparable {}
