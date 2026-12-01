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
        .library(name: "Time Foundation Integration", targets: ["Time Foundation Integration"]),
        .library(name: "Time Test Support", targets: ["Time Test Support"]),
    ],
    traits: [
        .trait(name: "Affine", description: "Affine integration")
    ],
    dependencies: [
        .package(url: "https://github.com/rule-codes/affine", branch: "main", traits: [.trait(name: "Tagged", condition: .when(traits: ["Affine"]))]),
        .package(url: "https://github.com/rule-codes/addition", branch: "main"),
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
    ],
    targets: [
        .testTarget(
            name: "Time Affine Tests",
            dependencies: [
                .target(name: "Time"),
                .product(name: "Affine", package: "affine"),
            ],
            path: "Tests/Time Affine Tests"
        ),
        .target(
            name: "Time",
            dependencies: [
                .product(name: "Affine", package: "affine"),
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
                .product(name: "Quantity", package: "quantity"),
            ],
            path: "Sources/Time"
        ),

        .target(
            name: "Time Foundation Integration",
            dependencies: [
                .target(name: "Time")
            ],
            path: "Sources/Time Foundation Integration"
        ),
        .target(
            name: "Time Test Support",
            dependencies: [
                .target(name: "Time")
            ],
            path: "Tests/Support"
        ),
        .testTarget(
            name: "Time Tests",
            dependencies: [
                .target(name: "Time"),
                .product(name: "Coordinate", package: "coordinate"),
                .product(name: "Cardinal", package: "cardinal"),
                .product(name: "Difference", package: "difference"),
                .product(name: "Division", package: "division"),
                .product(name: "Magnitude", package: "magnitude"),
                .product(name: "Polarity", package: "polarity"),
                .product(name: "Rational", package: "rational"),
                .product(name: "Ratio", package: "ratio"),
                .product(name: "Tagged", package: "tagged"),
                .target(name: "Time Test Support"),
                .target(name: "Time Foundation Integration"),
            ],
            path: "Tests/Time Tests"
        ),
    ],
    swiftLanguageModes: [.v6]
)

for target in package.targets {
    target.swiftSettings = [
        .strictMemorySafety(),
        .enableUpcomingFeature("ExistentialAny"),
        .enableUpcomingFeature("InternalImportsByDefault"),
        .enableUpcomingFeature("MemberImportVisibility"),
        .enableUpcomingFeature("NonisolatedNonsendingByDefault"),
        .enableExperimentalFeature("Lifetimes"),
        .enableUpcomingFeature("InferIsolatedConformances"),
    ]
}
