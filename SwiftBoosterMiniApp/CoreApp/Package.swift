// swift-tools-version: 6.2
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "CoreApp",
    platforms: [
        .iOS(.v15),
        .macOS(.v12),
    ],
    products: [
        // Products define the executables and libraries a package produces, making them visible to other packages.
        .library(
            name: "CoreApp",
            targets: ["CoreApp"]
        ),
    ],
    dependencies: [
        .package(
            url: "https://github.com/qababadr/SwiftBooster.git",
            exact: "1.0.10"
        )
    ],
    targets: [
        // Targets are the basic building blocks of a package, defining a module or a test suite.
        // Targets can depend on other targets in this package and products from dependencies.
        .target(
            name: "CoreApp",
            dependencies: [
                .product(name: "SwiftBooster", package: "SwiftBooster")
            ]
        ),
        .testTarget(
            name: "CoreAppTests",
            dependencies: ["CoreApp"]
        ),
    ]
)
