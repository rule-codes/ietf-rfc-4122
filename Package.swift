// swift-tools-version: 6.4

import PackageDescription

let package = Package(
    name: "ietf-rfc-4122",
    platforms: [
        .macOS(.v27),
        .iOS(.v27),
        .tvOS(.v27),
        .watchOS(.v27),
        .visionOS(.v27),
    ],
    products: [
        .library(
            name: "IETF RFC 4122",
            targets: ["IETF RFC 4122"]
        ),
        .library(
            name: "IETF RFC 4122 Dependency",
            targets: ["IETF RFC 4122 Dependency"]
        ),
        .library(
            name: "IETF RFC 4122 Test Support",
            targets: ["IETF RFC 4122 Test Support"]
        ),
    ],
    dependencies: [
        .package(url: "https://github.com/rule-codes/ietf-rfc", branch: "main"),
        .package(
            url: "https://github.com/rule-codes/ascii",
            branch: "main"
        ),
        .package(
            url: "https://github.com/rule-codes/byte",
            branch: "main"
        ),
        .package(
            url: "https://github.com/rule-codes/standard-library-extensions",
            branch: "main"
        ),
        .package(
            url: "https://github.com/rule-codes/dependency",
            branch: "main"
        ),
    ],
    targets: [
        .target(
            name: "IETF RFC 4122",
            dependencies: [
                .product(name: "IETF RFC", package: "ietf-rfc"),
                .product(name: "ASCII", package: "ascii"),
                .product(name: "Byte", package: "byte"),
                .product(
                    name: "Standard Library Extensions",
                    package: "standard-library-extensions"
                ),
                .product(name: "Dependency", package: "dependency"),
            ]
        ),
        .target(
            name: "IETF RFC 4122 Dependency",
            dependencies: [
                .target(name: "IETF RFC 4122"),
                .product(name: "Dependency", package: "dependency"),
            ]
        ),
        .target(
            name: "IETF RFC 4122 Test Support",
            dependencies: [
                .target(name: "IETF RFC 4122")
            ],
            path: "Tests/Support"
        ),
        .testTarget(
            name: "IETF RFC 4122 Dependency Tests",
            dependencies: [
                .target(name: "IETF RFC 4122 Dependency"),
                .product(name: "Dependency Test Support", package: "dependency"),
            ]
        ),
        .testTarget(
            name: "IETF RFC 4122 Tests",
            dependencies: [
                .target(name: "IETF RFC 4122")
            ],
            exclude: [
                "IETF.RFC.4122.UUID Foundation Comparison Tests.swift"
            ]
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
