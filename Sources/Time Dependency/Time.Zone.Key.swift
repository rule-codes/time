#if Dependency
    import Dependency
    import Time
    import Time_Foundation_Integration

    extension Time.Zone {
        internal enum Key: Dependency.Key {
        }
    }

    extension Time.Zone.Key {
        typealias Value = Time.Zone.Rule

        #if hasFeature(Embedded)
            static var liveValue: Time.Zone.Rule { Time.Zone.Rule { _ in .utc } }
        #else
            static var liveValue: Time.Zone.Rule { Time.Zone.Rule.system }
        #endif

        static var testValue: Time.Zone.Rule { Time.Zone.Rule { _ in .utc } }

        static var previewValue: Time.Zone.Rule { Time.Zone.Rule { _ in .utc } }
    }
#endif
