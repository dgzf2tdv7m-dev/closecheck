// swift-tools-version: 6.3
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "CloseCheck",
    platforms: [
        .macOS(.v14)
    ],
    products: [
        .executable(name: "CloseCheck", targets: ["CloseCheck"]),
        .library(name: "CloseCheckCore", targets: ["CloseCheckCore"]),
    ],
    targets: [
        .target(
            name: "CloseCheckCore",
            linkerSettings: [
                .linkedFramework("CoreGraphics"),
                .linkedFramework("IOKit")
            ]
        ),
        .executableTarget(
            name: "CloseCheck",
            dependencies: ["CloseCheckCore"],
            linkerSettings: [
                .linkedFramework("AppKit")
            ]
        ),
        .testTarget(
            name: "CloseCheckTests",
            dependencies: ["CloseCheckCore"]
        ),
    ],
    swiftLanguageModes: [.v6]
)
