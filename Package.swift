// swift-tools-version:5.9
import PackageDescription

let package = Package(
    name: "WindMillPTGAdapter",
    platforms: [.iOS("12.0")],
    products: [
        .library(name: "PTGAdapter", targets: ["PTGAdapterSupport"])
    ],
    dependencies: [
        .package(url: "https://github.com/songgangqiang0619/WindMillSDK-RC.git", exact: "5.12.4"),
        .package(url: "https://gitee.com/junche/ptgad-sdk.git", exact: "3.0.34")
    ],
    targets: [
        .binaryTarget(name: "WindMillPTGAdapter", url: "https://sdkres.sigmob.cn/ToBid/ios/spm/rc/sha256/f88d7863ca09ab2e7100a049a6a1116f72e3b4828f17f3b97c42fc424bcee505/WindMillPTGAdapter.xcframework.zip", checksum: "f88d7863ca09ab2e7100a049a6a1116f72e3b4828f17f3b97c42fc424bcee505"),
        .target(name: "PTGAdapterSupport", dependencies: [
            .target(name: "WindMillPTGAdapter"),
            .product(name: "ToBidSDK", package: "windmillsdk-rc"),
            .product(name: "PTGAdFramework", package: "ptgad-sdk")
        ])
    ]
)
