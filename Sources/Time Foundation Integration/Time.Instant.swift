#if !hasFeature(Embedded)
    public import Foundation
    public import Time

    extension Time.Instant {

        public init(_ date: Foundation.Date) throws(Time.Instant.Error) {
            let interval = date.timeIntervalSince1970
            let floored = interval.rounded(.down)
            guard
                let seconds = Int64(exactly: floored),
                let nanoseconds = Int32(exactly: ((interval - floored) * 1_000_000_000).rounded())
            else { throw .overflow }
            try self.init(secondsSinceUnixEpoch: seconds, nanosecondFraction: nanoseconds)
        }
    }
#endif
