// swift-tools-version: 6.2

import PackageDescription

let package = Package(
    name: "swift-url-expressible-by-argument",
    platforms: [
        .macOS(.v13),
        .macCatalyst(.v16),
        .iOS(.v16),
        .tvOS(.v16),
        .watchOS(.v9),
        .visionOS(.v1),
    ],
    products: [
        .library(
            name: "URLExpressibleByArgument",
            targets: ["URLExpressibleByArgument"]
        ),
    ],
    dependencies: [
        .package(
            url: "https://github.com/apple/swift-argument-parser.git",
            from: "1.7.0"
        ),
    ],
    targets: [
        .target(
            name: "URLExpressibleByArgument",
            dependencies: [
                .product(
                    name: "ArgumentParser",
                    package: "swift-argument-parser"
                )
            ]
        ),
        .testTarget(
            name: "URLExpressibleByArgumentTests",
            dependencies: ["URLExpressibleByArgument"]
        ),
    ]
)
