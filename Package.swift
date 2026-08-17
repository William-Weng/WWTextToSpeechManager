// swift-tools-version: 5.10
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "WWTextToSpeechManager",
    platforms: [
        .iOS(.v17)
    ],
    products: [
        .library(name: "WWTextToSpeechManager", targets: ["WWTextToSpeechManager"]),
    ],
    targets: [
        .target(name: "WWTextToSpeechManager"),
    ],
    swiftLanguageVersions: [
        .v5
    ]
)
