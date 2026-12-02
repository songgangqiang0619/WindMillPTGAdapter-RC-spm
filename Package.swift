// swift-tools-version:5.9
// Optional PTG package for the ToBid RC channel.
import PackageDescription

let package = Package(
    name: "WindMillPTGAdapter",
    platforms: [.iOS("12.0")],
    products: [
        .library(name: "PTGAdapter", targets: ["ToBidPTGIntegration"])
    ],
    dependencies: [
        .package(url: "https://github.com/songgangqiang0619/WindMillSDK-RC-spm.git", exact: "5.11.4"),
        .package(url: "https://gitee.com/junche/ptgad-sdk.git", exact: "3.0.27")
    ],
    targets: [
        .binaryTarget(
            name: "WindMillPTGAdapter",
            url: "https://sdkres.sigmob.cn/ToBid/ios/spm/rc/sha256/60b22268e1fa5175e6a4116d15aa458ac52d71f7323e61b0c46535604edb3f3c/WindMillPTGAdapter.xcframework.zip",
            checksum: "60b22268e1fa5175e6a4116d15aa458ac52d71f7323e61b0c46535604edb3f3c"
        ),
        .target(name: "ToBidPTGIntegration", dependencies: [
            .target(name: "WindMillPTGAdapter"),
            .product(name: "ToBidSDK", package: "windmillsdk-rc-spm"),
            .product(name: "PTGAdFramework", package: "ptgad-sdk")
        ])
    ]
)
