// swift-tools-version: 6.2
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "VisitationFeature",
    platforms: [.iOS(.v15)],
    products: [
        // Products define the executables and libraries a package produces, making them visible to other packages.
        .library(
            name: "VisitationFeature",
            targets: ["VisitationFeature"]
        ),
    ],
    dependencies: [
        .package(name: "CoreApp", path: "../CoreApp"),
        .package(name: "CoreUI", path: "../CoreUI")
    ],
    targets: [
        // Targets are the basic building blocks of a package, defining a module or a test suite.
        // Targets can depend on other targets in this package and products from dependencies.
        .target(
            name: "VisitationFeature",
            dependencies: [
                "CoreApp",
                "CoreUI"
            ]
        ),
        .testTarget(
            name: "VisitationFeatureTests",
            dependencies: ["VisitationFeature"]
        ),
    ]
)
