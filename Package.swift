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

// MARK: - Upcoming feature flags for Swift 6
package.targets.forEach {
    $0.swiftSettings = [
        .existentialAny,
        .internalImportsByDefault,
        .memberImportVisibility,
    ]
}

// ref: https://github.com/treastrain/swift-upcomingfeatureflags-cheatsheet
private extension SwiftSetting {
    static let existentialAny: Self = .enableUpcomingFeature("ExistentialAny")                        // SE-0335, Swift 5.6,  SwiftPM 5.8+
    static let internalImportsByDefault: Self = .enableUpcomingFeature("InternalImportsByDefault")    // SE-0409, Swift 6.0,  SwiftPM 6.0+
    static let memberImportVisibility: Self = .enableUpcomingFeature("MemberImportVisibility")        // SE-0444, Swift 6.1,  SwiftPM 6.1+
}
