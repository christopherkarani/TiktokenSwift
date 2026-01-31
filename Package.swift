// swift-tools-version:5.9
import PackageDescription

let package = Package(
    name: "TiktokenSwift",
    platforms: [
        .macOS(.v14),
        .iOS(.v16),
        .tvOS(.v16),
        .watchOS(.v9)
    ],
    products: [
        .library(
            name: "TiktokenSwift",
            targets: ["TiktokenSwift"]),
    ],
    dependencies: [
        .package(url: "https://github.com/DePasqualeOrg/swift-tiktoken.git", from: "0.0.1")
    ],
    targets: [
        .target(
            name: "TiktokenSwift",
            dependencies: [
                .product(name: "SwiftTiktoken", package: "swift-tiktoken")
            ],
            path: "Sources/TiktokenSwift"
        ),
        .testTarget(
            name: "TiktokenSwiftTests",
            dependencies: ["TiktokenSwift"],
            path: "Tests/TiktokenSwiftTests"
        ),
    ]
)
