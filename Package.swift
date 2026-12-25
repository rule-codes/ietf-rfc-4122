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
    traits: [
        .trait(name: "Dependency", description: "IETF RFC 4122 Dependency: the dependency values of IETF RFC 9562 Dependency under the RFC 4122 names")
    ],
    dependencies: [
        .package(
            url: "https://github.com/rule-codes/ietf-rfc-9562",
            branch: "main",
            traits: [.trait(name: "Dependency", condition: .when(traits: ["Dependency"]))]
        )
    ],
    targets: [
        .target(
            name: "IETF RFC 4122",
            dependencies: [
                .product(name: "IETF RFC 9562", package: "ietf-rfc-9562")
            ]
        ),
        .target(
            name: "IETF RFC 4122 Dependency",
            dependencies: [
                .target(name: "IETF RFC 4122"),
                .product(name: "IETF RFC 9562 Dependency", package: "ietf-rfc-9562", condition: .when(traits: ["Dependency"])),
            ]
        ),
        .target(
            name: "IETF RFC 4122 Test Support",
            dependencies: [
                .target(name: "IETF RFC 4122"),
                .product(name: "IETF RFC 9562 Test Support", package: "ietf-rfc-9562"),
            ],
            path: "Tests/Support"
        ),
        .testTarget(
            name: "IETF RFC 4122 Tests",
            dependencies: [
                .target(name: "IETF RFC 4122")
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
