public import Rational

extension Time {
    public struct Yoctosecond {
        public let value: Rational

        public init(_ value: Rational) { self.value = value }
    }
}

extension Time.Yoctosecond: Swift.Equatable {}

extension Time.Yoctosecond: Swift.Hashable {}

extension Time.Yoctosecond: Swift.Sendable {}

#if !hasFeature(Embedded)
    extension Time.Yoctosecond: Swift.Codable {
        public init(from decoder: any Decoder) throws {
            self.init(try Rational(from: decoder))
        }

        public func encode(to encoder: any Encoder) throws {
            try value.encode(to: encoder)
        }
    }
#endif

extension Time.Yoctosecond: Swift.Comparable {}
