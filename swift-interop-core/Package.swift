// swift-package: Swift 5.9
// swift-tools-version: 5.9

import PackageDescription

let package = Package(
    name: "swift-interop-core",
    platforms: [.macOS(.v13)],
    dependencies: [
        .package(url: "https://github.com/apple/swift-syntax.git", from: "509.0.0"),
    ],
    targets: [
        .executableTarget(
            name: "interop-scanner",
            dependencies: [
                .product(name: "SwiftSyntax", package: "swift-syntax"),
                .product(name: "SwiftSyntaxParser", package: "swift-syntax"),
            ]
        ),
        .testTarget(
            name: "interop-scanner-tests",
            dependencies: ["interop-scanner"]
        ),
    ]
)

