// swift-tools-version:6.0
import PackageDescription

let package = Package(
    name: "HanmadiSdk",
    platforms: [
        .macOS(.v13)
    ],
    products: [
        .library(
            name: "HanmadiSdk",
            targets: ["HanmadiSdk"]
        )
    ],
    dependencies: [
        .package(url: "https://github.com/vapor/vapor.git", from: "4.115.0")
    ],
    targets: [
        .target(
            name: "HanmadiSdk",
            dependencies: [
                .product(name: "Vapor", package: "vapor")
            ],
            path: "Sources/SDK"
        )
    ]
)
