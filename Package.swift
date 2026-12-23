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
            url: "https://github.com/Sumeshwar-pandey/ios-consent-sdk/releases/download/0.5.1/AnumatiConsent.xcframework.zip",
            checksum: "8c35e6c0bedcba6614a53fa22f0ab9c2f49f2df5d1ac95168e108d9fd4492222"
        )
    ]
)
