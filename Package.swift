// swift-tools-version:5.5
import PackageDescription

let package = Package(
    name: "RNFeedbackForm",
    platforms: [
        .iOS(.v12)
    ],
    products: [
        .library(
            name: "RNFeedbackForm",
            targets: ["RNFeedbackForm"]
        )
    ],
    dependencies: [
        // React Native dependencies will be linked by the host app
    ],
    targets: [
        .target(
            name: "RNFeedbackForm",
            dependencies: [],
            path: "ios",
            sources: ["RNFeedbackFormModule.m", "RNFeedbackFormModule.swift"],
            publicHeadersPath: ".",
            cSettings: [
                .headerSearchPath("../node_modules/react-native/React"),
                .headerSearchPath("../node_modules/react-native/ReactCommon"),
            ]
        )
    ]
)
