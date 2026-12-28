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
            url: "https://github.com/Sumeshwar-pandey/ios-consent-sdk/releases/download/0.5.4/AnumatiConsent.xcframework.zip",
            checksum: "9aa97ac75d00a032bf0778d4862419bdcf7598158fcfd808b77d6e42a0dfdc1d"
        )
    ]
)
