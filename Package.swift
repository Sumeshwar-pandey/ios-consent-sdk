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
            url: "https://github.com/Sumeshwar-pandey/ios-consent-sdk/releases/download/0.4.3/AnumatiConsent.xcframework.zip",
            checksum: "109e1cc81019411ed247250d813c5a9909cdfa59c772f75ab46c550a2dd9b0a6"
        )
    ]
)
