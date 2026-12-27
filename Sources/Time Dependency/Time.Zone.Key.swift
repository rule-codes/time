#if Dependency
    import Dependency
    import Time

    #if os(macOS) || os(iOS) || os(tvOS) || os(watchOS) || os(visionOS)
        import Darwin
    #elseif os(Linux) && canImport(Glibc)
        import Glibc
    #elseif os(Linux) && canImport(Musl)
        import Musl
    #elseif os(Android)
        import Android
    #elseif os(Windows)
        import ucrt
    #endif

    extension Time.Zone {
        internal enum Key: Dependency.Key {
        }
    }

    extension Time.Zone.Key {
        typealias Value = Time.Zone.Rule

        static var liveValue: Time.Zone.Rule { Time.Zone.Rule { instant in system(at: instant) } }

        static var testValue: Time.Zone.Rule { Time.Zone.Rule { _ in .utc } }

        static var previewValue: Time.Zone.Rule { Time.Zone.Rule { _ in .utc } }

        private static func system(at instant: Time.Instant) -> Time.Zone {
            #if hasFeature(Embedded) || os(WASI)
                return .utc
            #elseif os(Windows)
                _tzset()
                var seconds = __time64_t(Swift.max(instant.seconds, 86_400))
                var local = tm()
                guard unsafe _localtime64_s(&local, &seconds) == 0 else { return .utc }
                return .seconds(Difference(exactly: Int(unsafe _mkgmtime64(&local) - seconds)))
            #else
                tzset()
                var seconds = time_t(clamping: instant.seconds)
                var local = unsafe tm()
                guard unsafe localtime_r(&seconds, &local) != nil else { return .utc }
                return .seconds(Difference(exactly: Int(unsafe local.tm_gmtoff)))
            #endif
        }
    }
#endif
