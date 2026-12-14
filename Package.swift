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
            url: "https://github.com/Sumeshwar-pandey/ios-consent-sdk/releases/download/0.4.1/AnumatiConsent.xcframework.zip",
            checksum: "e39e686d75a2deae902aa59070b68edd468c33533aa65e69a32cf8acf6572da2"
        )
    ]
)
