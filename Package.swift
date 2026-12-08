// swift-tools-version:5.3
// 完整供应版本；二进制直接保存在本 Git 仓库。
import PackageDescription

let package = Package(
    name: "XAdFunteeSDKAd",
    platforms: [.iOS("11.0")],
    products: [
        .library(name: "XAdFunteeSDKAd", targets: ["FunteeFullSupport"])
    ],
    dependencies: [
        .package(url: "https://github.com/bofan-sdk/AdWangMaiSDK-SPM.git", .exact("8.2.4"))
    ],
    targets: [
        .binaryTarget(name: "XAdFunteeSDKAd", path: "Binaries/XAdFunteeSDKAd.xcframework"),
        .binaryTarget(name: "OneAdSDK", path: "Binaries/OneAdSDK.xcframework"),
        .target(name: "FunteeFullSupport", dependencies: ["XAdFunteeSDKAd", .product(name: "AdWangMaiSDK", package: "AdWangMaiSDK-SPM"), "OneAdSDK"], resources: [.copy("Resources/XrsImage.bundle")], publicHeadersPath: "include", linkerSettings: [.linkedFramework("Foundation"), .linkedFramework("UIKit"), .linkedFramework("WebKit"), .linkedFramework("StoreKit"), .linkedFramework("AdSupport"), .linkedFramework("CoreLocation"), .linkedFramework("CoreMotion"), .linkedFramework("CoreImage"), .linkedFramework("AVFoundation"), .linkedFramework("CoreMedia"), .linkedFramework("CoreVideo"), .linkedFramework("CoreGraphics"), .linkedFramework("QuartzCore"), .linkedFramework("AudioToolbox"), .linkedFramework("Security"), .linkedFramework("SystemConfiguration"), .linkedFramework("ImageIO"), .linkedFramework("Accelerate"), .linkedFramework("AppTrackingTransparency"), .linkedFramework("CoreTelephony"), .linkedFramework("CFNetwork"), .linkedFramework("Metal"), .linkedFramework("MobileCoreServices"), .linkedLibrary("z"), .linkedLibrary("c++"), .linkedLibrary("sqlite3")])
    ]
)
