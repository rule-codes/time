#if !hasFeature(Embedded)
    public import Foundation
    public import Time

    extension Time.Zone.Rule {

        public init(_ zone: Foundation.TimeZone) {
            self.init { instant in .seconds(Difference(exactly: zone.secondsFromGMT(for: Foundation.Date(instant)))) }
        }

        public static var system: Self { Self(Foundation.TimeZone.current) }
    }
#endif
