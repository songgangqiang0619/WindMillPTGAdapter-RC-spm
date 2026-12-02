// swift-tools-version:5.9
// Compatibility package: new integrations select PTGAdapter directly in WindMillSDK.
import PackageDescription

let package = Package(
    name: "WindMillPTGAdapter",
    platforms: [.iOS("12.0")],
    products: [
        .library(name: "PTGAdapter", targets: ["ToBidPTGIntegration"])
    ],
    dependencies: [
        .package(url: "https://github.com/songgangqiang0619/WindMillSDK-RC-spm.git", exact: "5.11.5")
    ],
    targets: [
        .target(name: "ToBidPTGIntegration", dependencies: [
            .product(name: "PTGAdapter", package: "windmillsdk-rc-spm")
        ])
    ]
)
