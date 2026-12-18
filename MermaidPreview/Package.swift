// swift-tools-version: 5.10
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "MermaidPreview",
    platforms: [
        .macOS("27.0"),
        .iOS("27.0"),
    ],
    products: [
        // Products define the executables and libraries a package produces, making them visible to other packages.
        .library(
            name: "MermaidPreview",
            targets: ["MermaidPreview"]),
    ],
    targets: [
        // Targets are the basic building blocks of a package, defining a module or a test suite.
        // Targets can depend on other targets in this package and products from dependencies.
        .target(
            name: "MermaidPreview",
            resources: [
                //.copy("_Resources")
            ]),
        .testTarget(
            name: "MermaidPreviewTests",
            dependencies: ["MermaidPreview"]),
    ]
)
