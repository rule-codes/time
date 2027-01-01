#if Dependency
    import Dependency_Test_Support
    import Standard_Library_Extensions_Test_Support
    import Testing
    import Time
    import Time_Dependency

    #if os(macOS)
        import Darwin
    #elseif os(Linux) && canImport(Glibc)
        import Glibc
    #elseif os(Linux) && canImport(Musl)
        import Musl
    #elseif os(Windows)
        import ucrt
    #endif

    extension Time.Zone {
        @Suite(.dependencies, .hang)
        struct Dependency {
            @Suite struct Unit {}
        }
    }

    extension Time.Zone.Dependency.Unit {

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

        #if os(macOS) || os(Linux) || os(Windows)
            @Test
            func `in live mode the zone is the one the system is set to`() async {
                await #expect(processExitsWith: .success) {
                    #if os(Windows)
                        _ = unsafe _putenv_s("TZ", "XXX-5:45")
                    #else
                        _ = unsafe setenv("TZ", "XXX-5:45", 1)
                    #endif
                    let expected = try Time.Zone(hours: 5, minutes: 45)
                    withDependencies(mode: .live) {
                        @Dependency(\.timeZone) var rule
                        #expect(rule.offset(at: Time.Instant(secondsSinceUnixEpoch: 1_000_000)) == expected)
                    }
                }
            }
        #endif

        #if os(macOS) || os(Linux)
            @Test
            func `the live rule follows a change of the system zone`() async {
                await #expect(processExitsWith: .success) {
                    let instant = Time.Instant(secondsSinceUnixEpoch: 1_000_000)
                    withDependencies(mode: .live) {
                        @Dependency(\.timeZone) var rule
                        _ = unsafe setenv("TZ", "XXX-1", 1)
                        #expect(rule.offset(at: instant) == .seconds(3_600))
                        _ = unsafe setenv("TZ", "YYY-2", 1)
                        #expect(rule.offset(at: instant) == .seconds(7_200))
                    }
                }
            }

            @Test
            func `an instant whose year the system cannot hold is read in UTC`() async {
                await #expect(processExitsWith: .success) {
                    _ = unsafe setenv("TZ", "XXX-1", 1)
                    withDependencies(mode: .live) {
                        @Dependency(\.timeZone) var rule
                        #expect(rule.offset(at: Time.Instant(secondsSinceUnixEpoch: .max)).isUTC)
                    }
                }
            }

            @Test
            func `the live rule follows the summer the summer time of the system zone`() async {
                await #expect(processExitsWith: .success) {
                    _ = unsafe setenv("TZ", "XXX-1YYY,M3.5.0,M10.5.0/3", 1)
                    let winter = try Time.Zone(hours: 1)
                    let summer = try Time.Zone(hours: 2)
                    withDependencies(mode: .live) {
                        @Dependency(\.timeZone) var rule
                        #expect(rule.offset(at: Time.Instant(secondsSinceUnixEpoch: 1_768_435_200)) == winter)
                        #expect(rule.offset(at: Time.Instant(secondsSinceUnixEpoch: 1_784_073_600)) == summer)
                    }
                }
            }
        #endif
    }
#endif
