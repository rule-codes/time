#if Dependency
    import Dependency
    import Time

    extension Time.Zone {
        internal enum Key: Dependency.Key {
        }
    }

    extension Time.Zone.Key {
        typealias Value = Time.Zone.Rule

        static var liveValue: Time.Zone.Rule { Time.Zone.Rule { _ in .utc } }

        static var testValue: Time.Zone.Rule { Time.Zone.Rule { _ in .utc } }

        static var previewValue: Time.Zone.Rule { Time.Zone.Rule { _ in .utc } }
    }
#endif
