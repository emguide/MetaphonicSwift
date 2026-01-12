// swift-tools-version: 5.9

import PackageDescription

let package = Package(
    name: "MetaphonicSwift",
    platforms: [
        .iOS(.v13),
        .macOS(.v10_15),
        .tvOS(.v13),
        .watchOS(.v6)
    ],
    products: [
        .library(
            name: "MetaphonicSwift",
            targets: ["MetaphonicSwift"]
        ),
    ],
    targets: [
        .target(
            name: "MetaphonicSwift"
        ),
        .testTarget(
            name: "MetaphonicSwiftTests",
            dependencies: ["MetaphonicSwift"],
            resources: [
                .copy("Resources")
            ]
        ),
    ]
)
