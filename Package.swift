// swift-tools-version:5.9
import PackageDescription

let package = Package(
    name: "WindMillPTGAdapter",
    platforms: [.iOS("12.0")],
    products: [
        .library(name: "PTGAdapter", targets: ["PTGAdapterSupport"])
    ],
    dependencies: [
        .package(url: "https://github.com/songgangqiang0619/WindMillSDK-RC-spm.git", exact: "5.12.1"),
        .package(url: "https://gitee.com/junche/ptgad-sdk.git", exact: "3.0.27")
    ],
    targets: [
        .binaryTarget(name: "WindMillPTGAdapter", url: "https://sdkres.sigmob.cn/ToBid/ios/spm/rc/sha256/c459346c4eac3e4988a21cb2010784070b3c03742061e7a468e67786a56a626e/WindMillPTGAdapter.xcframework.zip", checksum: "c459346c4eac3e4988a21cb2010784070b3c03742061e7a468e67786a56a626e"),
        .target(name: "PTGAdapterSupport", dependencies: [
            .target(name: "WindMillPTGAdapter"),
            .product(name: "ToBidSDK", package: "windmillsdk-rc-spm"),
            .product(name: "PTGAdFramework", package: "ptgad-sdk")
        ])
    ]
)
