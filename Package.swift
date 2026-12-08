// swift-tools-version:5.9
import PackageDescription

let package = Package(
    name: "AnumatiConsent",
    platforms: [.iOS(.v13)],
    products: [
        .library(name: "AnumatiConsent", targets: ["AnumatiConsent"])
    ],
    targets: [
        .binaryTarget(
            name: "AnumatiConsent",
            url: "https://github.com/Sumeshwar-pandey/ios-consent-sdk/releases/download/0.2.3/AnumatiConsent.xcframework.zip",
            checksum: "d479164e6617fc1c4efed610d3530ed7d5a3578289a10218669730c740777bb1"
        )
    ]
)
