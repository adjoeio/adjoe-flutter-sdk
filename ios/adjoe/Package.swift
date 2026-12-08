// swift-tools-version: 5.9

import PackageDescription

let package = Package(
    name: "adjoe",
    platforms: [
        .iOS("14.0"),
    ],
    products: [
        .library(name: "adjoe", targets: ["adjoe"]),
    ],
    targets: [
        .binaryTarget(
            name: "PlaytimeMonetize",
            url: "https://releases.adjoe.io/files/playtime/ios/monetize/5.1.6/PlaytimeSDK.zip",
            checksum: "3c3bab87e99ade4d939fe501b2243a6ddc91c1eaa6adf77073fb56884e0dd044"
        ),
        .target(
            name: "adjoe",
            dependencies: [
                "PlaytimeMonetize",
            ]
        ),
    ]
)
