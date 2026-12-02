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
            url: "https://github.com/Sumeshwar-pandey/ios-consent-sdk/releases/download/0.1.2/AnumatiConsent.xcframework.zip",
            checksum: "03677ee73122268de6da803f1255b7b97037e4939384ca02794dda67aa9af603"
        )
    ]
)
