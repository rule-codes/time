#if !hasFeature(Embedded)
    public import Foundation
    public import Time

    extension Foundation.Date {

        public init(_ instant: Time.Instant) {
            self.init(
                timeIntervalSince1970: Double(instant.seconds)
                    + Double(instant.nanoseconds) / 1_000_000_000
            )
        }
    }
#endif
