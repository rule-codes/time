#if Dependency
    public import Dependency
    public import Time

    extension Dependency.Values {

        public var timeZone: Time.Zone.Rule {
            get { self[Time.Zone.Key.self] }
            set { self[Time.Zone.Key.self] = newValue }
        }
    }
#endif
