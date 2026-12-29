// swift-tools-version:5.9
import PackageDescription

let package = Package(
    name: "WindMillPTGAdapter",
    platforms: [.iOS("12.0")],
    products: [
        .library(name: "PTGAdapter", targets: ["PTGAdapterSupport"])
    ],
    dependencies: [
        .package(url: "https://github.com/songgangqiang0619/WindMillSDK-RC-spm.git", exact: "5.12.3"),
        .package(url: "https://gitee.com/junche/ptgad-sdk.git", exact: "3.0.27")
    ],
    targets: [
        .binaryTarget(name: "WindMillPTGAdapter", url: "https://sdkres.sigmob.cn/ToBid/ios/spm/rc/sha256/53c2eb0a9f41aa6310ad8e91a1f6b62495a5f94bbbbecd244fa3b1c4124bb33e/WindMillPTGAdapter.xcframework.zip", checksum: "53c2eb0a9f41aa6310ad8e91a1f6b62495a5f94bbbbecd244fa3b1c4124bb33e"),
        .target(name: "PTGAdapterSupport", dependencies: [
            .target(name: "WindMillPTGAdapter"),
            .product(name: "ToBidSDK", package: "windmillsdk-rc-spm"),
            .product(name: "PTGAdFramework", package: "ptgad-sdk")
        ])
    ]
)
