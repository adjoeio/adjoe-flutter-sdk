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
            url: "https://releases.adjoe.io/files/playtime/ios/monetize/5.1.7/PlaytimeSDK.zip",
            checksum: "def731f2bd3578b48d7be4ea3efc4bd3a3c0aa489282e785e82f3bb06549eb3b"
        ),
        .target(
            name: "adjoe",
            dependencies: [
                "PlaytimeMonetize",
            ]
        ),
    ]
)
