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
            url: "https://github.com/Sumeshwar-pandey/ios-consent-sdk/releases/download/0.5.3/AnumatiConsent.xcframework.zip",
            checksum: "0c684fd0b52aafd40314186de9ea8d73e260df99e05a7ee685cd36243fa06227"
        )
    ]
)
