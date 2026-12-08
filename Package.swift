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
            url: "https://github.com/Sumeshwar-pandey/ios-consent-sdk/releases/download/0.3.0/AnumatiConsent.xcframework.zip",
            checksum: "d0af18db751bb8216f4ce4f0f7ada0ae76ff18eebd49a6e3db66b7784aaa5e3b"
        )
    ]
)
