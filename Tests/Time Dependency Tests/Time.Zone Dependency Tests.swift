#if Dependency
    import Dependency_Test_Support
    import Testing
    import Time
    import Time_Dependency

    extension Time.Zone {
        @Suite(.dependencies, .timeLimit(.minutes(1)))
        struct Dependency {
            @Suite struct Unit {}
        }
    }

    extension Time.Zone.Dependency.Unit {

        @Test
        func `in live mode the zone resolves to UTC`() {
            withDependencies(mode: .live) {
                @Dependency(\.timeZone) var rule
                #expect(rule.offset(at: Time.Instant(secondsSinceUnixEpoch: 0)).isUTC)
            }
        }

        @Test
        func `in preview mode the zone resolves to UTC`() {
            withDependencies(mode: .preview) {
                @Dependency(\.timeZone) var rule
                #expect(rule.offset(at: Time.Instant(secondsSinceUnixEpoch: 0)).isUTC)
            }
        }

        @Test
        func `test mode resolves the zone to UTC`() {
            withDependencies(mode: .test) {
                @Dependency(\.timeZone) var rule
                #expect(rule.offset(at: Time.Instant(secondsSinceUnixEpoch: 0)).isUTC)
            }
        }

        @Test
        func `an overriding rule is read`() throws {
            let plusTwo = try Time.Zone(hours: 2)
            withDependencies {
                $0.timeZone = Time.Zone.Rule { _ in plusTwo }
            } operation: {
                @Dependency(\.timeZone) var rule
                #expect(rule.offset(at: Time.Instant(secondsSinceUnixEpoch: 0)) == plusTwo)
            }
        }
    }
#endif
