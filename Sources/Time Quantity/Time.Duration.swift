#if Quantity
    public import Quantity
    public import Tagged
    public import Time

    extension Time.Duration: Quantity.Kind {
        public static var dimension: Quantity.Dimension { Quantity.Dimension(time: 1) }
    }

    extension Time.Duration {
        public typealias Value<Scalar> = Tagged<Time.Duration, Scalar>

        @inlinable
        public static func seconds<Scalar>(_ scalar: Scalar) -> Value<Scalar> {
            amount(scalar)
        }

        @inlinable
        public static func seconds<Scalar: BinaryFloatingPoint>(_ duration: Swift.Duration) -> Value<Scalar> {
            let parts = duration.components
            return amount(Scalar(parts.seconds) + Scalar(parts.attoseconds) / 1_000_000_000_000_000_000)
        }
    }
#endif
