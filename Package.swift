// swift-tools-version: 6.0

import PackageDescription

// Used by React Native's Swift Package Manager setup (`npx react-native spm`, React Native 0.88+).
// CocoaPods uses RNThumbnail.podspec: keep both in sync when adding dependencies or moving native sources.
//
// The package can only be built inside a React Native app. The autolinker links it into
// <ios>/build/generated/autolinking/libs/RNThumbnail, and the paths below are relative to that link.

let package = Package(
    // Must match `swiftpmConfig.name` in package.json
    name: "RNThumbnail",
    platforms: [.iOS("15.1")],
    products: [
        .library(name: "RNThumbnail", targets: ["RNThumbnailObjC"]),
    ],
    dependencies: [
        .package(name: "ReactNative", path: "../../../../xcframeworks"),
    ],
    targets: [
        // Must not be named RNThumbnail: SwiftPM would use RNThumbnail.h as the umbrella header and reject
        // the RNThumbnail.xcodeproj folder next to it, even though it is excluded
        .target(
            name: "RNThumbnailObjC",
            dependencies: [
                .product(name: "ReactHeaders", package: "ReactNative"),
                .product(name: "ReactNativeHeaders", package: "ReactNative"),
                .product(name: "ReactNativeDependenciesHeaders", package: "ReactNative"),
            ],
            path: "ios",
            exclude: ["RNThumbnail.xcodeproj"],
            publicHeadersPath: ".",
            linkerSettings: [
                .linkedFramework("AVFoundation"),
                .linkedFramework("Photos"),
                .linkedFramework("UIKit"),
            ]
        ),
    ]
)
