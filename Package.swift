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
        .package(url: "https://github.com/songgangqiang0619/WindMillSDK-RC-spm.git", exact: "5.11.1"),
        .package(url: "https://gitee.com/junche/ptgad-sdk.git", exact: "3.0.27")
    ],
    targets: [
        .binaryTarget(
            name: "WindMillPTGAdapter",
            url: "https://sdkres.sigmob.cn/ToBid/ios/spm/qa/5.11.0-rc.1/3a7d06f3ddd757b1/WindMillPTGAdapter.xcframework.zip",
            checksum: "74a317b9f154fcc0493bdf795a89db4c464d39765200751475cfaf8129169e49"
        ),
        .target(name: "ToBidPTGIntegration", dependencies: [
            .target(name: "WindMillPTGAdapter"),
            .product(name: "ToBidSDK", package: "windmillsdk-rc-spm"),
            .product(name: "PTGAdFramework", package: "ptgad-sdk")
        ])
    ]
)
