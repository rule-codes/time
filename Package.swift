// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "time",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [
        .library(name: "Time", targets: ["Time"]),
        .library(name: "Time Dependency", targets: ["Time Dependency"]),
        .library(name: "Time Foundation Integration", targets: ["Time Foundation Integration"]),
        .library(name: "Time Quantity", targets: ["Time Quantity"]),
        .library(name: "Time Test Support", targets: ["Time Test Support"]),
    ],
    traits: [
        .trait(name: "Affine", description: "Affine integration"),
        .trait(
            name: "Dependency",
            description:
                "Time Dependency: the key `timeZone` of the dependency values, a `Time.Zone.Rule`; live it is the system zone (`TZ`, else the zone file), on Windows from 2 January 1970; WASI and Embedded Swift have no system zone and give UTC; tests and previews give UTC"
        ),
        .trait(name: "Quantity", description: "Time Quantity: `Time.Duration` as a kind of quantity, in seconds"),
    ],
    dependencies: [
        .package(url: "https://github.com/rule-codes/affine", branch: "main", traits: [.trait(name: "Tagged", condition: .when(traits: ["Affine"]))]),
        .package(url: "https://github.com/rule-codes/addition", branch: "main"),
        .package(url: "https://github.com/rule-codes/dependency", branch: "main"),
        .package(url: "https://github.com/rule-codes/magnitude", branch: "main"),
        .package(url: "https://github.com/rule-codes/polarity", branch: "main"),
        .package(url: "https://github.com/rule-codes/coordinate", branch: "main"),
        .package(url: "https://github.com/rule-codes/cardinal", branch: "main"),
        .package(url: "https://github.com/rule-codes/difference", branch: "main"),
        .package(url: "https://github.com/rule-codes/division", branch: "main"),
        .package(url: "https://github.com/rule-codes/rational", branch: "main"),
        .package(url: "https://github.com/rule-codes/ratio", branch: "main"),
        .package(url: "https://github.com/rule-codes/tagged", branch: "main"),
        .package(url: "https://github.com/rule-codes/quantity", branch: "main"),
        .package(url: "https://github.com/rule-codes/standard-library-extensions", branch: "main"),
    ],
    targets: [
        .target(
            name: "Time",
            dependencies: [
                .product(name: "Affine", package: "affine", condition: .when(traits: ["Affine"])),
                .product(name: "Addition", package: "addition"),
                .product(name: "Coordinate", package: "coordinate"),
                .product(name: "Cardinal", package: "cardinal"),
                .product(name: "Difference", package: "difference"),
                .product(name: "Division", package: "division"),
                .product(name: "Magnitude", package: "magnitude"),
                .product(name: "Polarity", package: "polarity"),
                .product(name: "Rational", package: "rational"),
                .product(name: "Ratio", package: "ratio"),
                .product(name: "Tagged", package: "tagged"),
            ],
            path: "Sources/Time"
        ),
        .target(
            name: "Time Quantity",
            dependencies: [
                .target(name: "Time"),
                .product(name: "Tagged", package: "tagged", condition: .when(traits: ["Quantity"])),
                .product(name: "Quantity", package: "quantity", condition: .when(traits: ["Quantity"])),
            ],
            path: "Sources/Time Quantity"
        ),

        .target(
            name: "Time Foundation Integration",
            dependencies: [
                .target(name: "Time")
            ],
            path: "Sources/Time Foundation Integration"
        ),
        .target(
            name: "Time Dependency",
            dependencies: [
                .target(name: "Time"),
                .product(name: "Dependency", package: "dependency", condition: .when(traits: ["Dependency"])),
            ],
            path: "Sources/Time Dependency"
        ),
        .target(
            name: "Time Test Support",
            dependencies: [
                .product(name: "Rational", package: "rational"),
                .target(name: "Time"),
            ],
            path: "Tests/Support"
        ),
        .testTarget(
            name: "Time Tests",
            dependencies: [
                .target(name: "Time"),
                .target(name: "Time Test Support"),
                .product(name: "Cardinal", package: "cardinal"),
                .product(name: "Difference", package: "difference"),
                .product(name: "Magnitude", package: "magnitude"),
                .product(name: "Polarity", package: "polarity"),
                .product(name: "Rational", package: "rational"),
                .product(name: "Ratio", package: "ratio"),
                .product(name: "Tagged", package: "tagged"),
                .target(name: "Time Foundation Integration"),
            ],
            path: "Tests/Time Tests"
        ),
        .testTarget(
            name: "Time Dependency Tests",
            dependencies: [
                .target(name: "Time"),
                .target(name: "Time Dependency"),
                .product(name: "Dependency Test Support", package: "dependency", condition: .when(traits: ["Dependency"])),
                .product(name: "Standard Library Extensions Test Support", package: "standard-library-extensions", condition: .when(traits: ["Dependency"])),
            ],
            path: "Tests/Time Dependency Tests"
        ),
        .testTarget(
            name: "Time Quantity Tests",
            dependencies: [
                .target(name: "Time Quantity")
            ],
            path: "Tests/Time Quantity Tests"
        ),
    ],
    swiftLanguageModes: [.v6]
)

for target in package.targets where ![.system, .binary, .plugin, .macro].contains(target.type) {
    target.swiftSettings =
        (target.swiftSettings ?? []) + [
            .strictMemorySafety(),
            .enableUpcomingFeature("ExistentialAny"),
            .enableUpcomingFeature("InternalImportsByDefault"),
            .enableUpcomingFeature("MemberImportVisibility"),
            .enableUpcomingFeature("NonisolatedNonsendingByDefault"),
            .enableUpcomingFeature("InferIsolatedConformances"),
            .enableExperimentalFeature("Lifetimes"),
            .treatAllWarnings(as: .error),
        ]
}
