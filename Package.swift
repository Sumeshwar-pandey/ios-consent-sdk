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
            url: "https://github.com/Sumeshwar-pandey/ios-consent-sdk/releases/download/0.5.5/AnumatiConsent.xcframework.zip",
            checksum: "46a9d66a1b415ca3507e209f4ed0a0632205fa0c3c1c3c928967651a11329479"
        )
    ]
)
