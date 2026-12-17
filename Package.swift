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
            url: "https://github.com/Sumeshwar-pandey/ios-consent-sdk/releases/download/0.4.2/AnumatiConsent.xcframework.zip",
            checksum: "35901138847e5d339b0cbdf6b3c693c4881a4ec9b750153470a38bcd67116251"
        )
    ]
)
