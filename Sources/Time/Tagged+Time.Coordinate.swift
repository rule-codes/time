public import Coordinate
public import Tagged

extension Tagged where Tag == Time, Underlying == Coordinate::Coordinate<1, Swift.Duration> {

    /// The coordinate at `offset` from the reference.
    public static func offset(_ offset: Swift.Duration) -> Self { Self(_unchecked: Underlying(rawValue: offset)) }
    public var offset: Swift.Duration { underlying.rawValue }
    public static var reference: Self { .offset(.zero) }
}
