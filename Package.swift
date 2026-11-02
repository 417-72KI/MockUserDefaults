// swift-tools-version:6.1
import PackageDescription

let package = Package(
    name: "MockUserDefaults",
    platforms: [
        .macOS(.v10_14),
        .iOS(.v12),
        .tvOS(.v12),
        .watchOS(.v5),
    ],
    products: [
        .library(
            name: "MockUserDefaults",
            targets: ["MockUserDefaults"]
        )
    ],
    targets: [
        .target(name: "MockUserDefaults"),
        .testTarget(
            name: "MockUserDefaultsTests",
            dependencies: ["MockUserDefaults"]
        ),
        .testTarget(
            name: "MockUserDefaultsSwiftTests",
            dependencies: ["MockUserDefaults"]
        ),
    ]
)
