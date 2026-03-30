// swift-tools-version: 6.0
import CompilerPluginSupport
import PackageDescription

let package = Package(
    name: "Macros",
    platforms: [
        .iOS(.v13),
        .macOS(.v10_15),
    ],
    products: [
        .library(name: "Macros", targets: ["Macros"]),
    ],
    dependencies: [
        .package(url: "https://github.com/pointfreeco/swift-dependencies", exact: "1.12.0"),
        .package(url: "https://github.com/Matejkob/swift-spyable", exact: "0.9.0"),
        .package(url: "https://github.com/swiftlang/swift-syntax", exact: "601.0.1"),
    ],
    targets: [
        .macro(
            name: "MacrosPlugin",
            dependencies: [
                .product(name: "SwiftSyntaxMacros", package: "swift-syntax"),
                .product(name: "SwiftCompilerPlugin", package: "swift-syntax"),
            ]
        ),
        .target(
            name: "Macros",
            dependencies: [
                "MacrosPlugin",
                .product(name: "Dependencies", package: "swift-dependencies"),
                .product(name: "Spyable", package: "swift-spyable"),
            ]
        ),
    ]
)
