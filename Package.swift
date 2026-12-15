// swift-tools-version: 6.0
import PackageDescription

// Swift Package Manager support for React Native's SwiftPM autolinking
// (react-native >= 0.88). CocoaPods users are unaffected; see the podspec.
// The two React Native packages are resolved by the autolinker relative to
// build/generated/autolinking/libs/IdscanSdk in the app.
// SwiftPM targets are single-language, so IDScan's vendored Swift wrapper
// (ios/IDScanIDParser.swift) builds in its own target, IdscanSdkParser.
let package = Package(
    name: "IdscanSdk",
    platforms: [.iOS(.v15)],
    products: [
        .library(name: "IdscanSdk", targets: ["IdscanSdk"]),
    ],
    dependencies: [
        .package(name: "ReactNative", path: "../../../../xcframeworks"),
        .package(name: "React-GeneratedCode", path: "../../../ios"),
    ],
    targets: [
        .binaryTarget(
            name: "IDScanPDFDetector",
            path: "ios/sdk/IDScanPDFDetector.xcframework"
        ),
        .binaryTarget(
            name: "IDScanMRZDetector",
            path: "ios/sdk/IDScanMRZDetector.xcframework"
        ),
        .binaryTarget(
            name: "IDScanIDParserNative",
            path: "ios/sdk/IDScanIDParserNative.xcframework"
        ),
        .target(
            name: "IdscanSdkParser",
            dependencies: ["IDScanIDParserNative"],
            path: "ios",
            sources: ["IDScanIDParser.swift"],
            swiftSettings: [
                .define("RCT_NEW_ARCH_ENABLED"),
            ]
        ),
        .target(
            name: "IdscanSdk",
            dependencies: [
                "IdscanSdkParser",
                "IDScanPDFDetector",
                "IDScanMRZDetector",
                .product(name: "ReactHeaders", package: "ReactNative"),
                .product(name: "ReactNativeHeaders", package: "ReactNative"),
                .product(name: "ReactNativeDependenciesHeaders", package: "ReactNative"),
                .product(name: "ReactAppHeaders", package: "React-GeneratedCode"),
            ],
            path: ".",
            exclude: ["ios/sdk", "ios/IdscanSdk.xcodeproj", "ios/IDScanIDParser.swift"],
            sources: ["ios"],
            publicHeadersPath: "ios",
            cSettings: [
                .define("RCT_NEW_ARCH_ENABLED", to: "1"),
            ],
            cxxSettings: [
                .define("RCT_NEW_ARCH_ENABLED", to: "1"),
                .define("DEBUG", .when(configuration: .debug)),
                .define("NDEBUG", .when(configuration: .release)),
            ]
        ),
    ]
)
