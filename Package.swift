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
            url: "https://github.com/Sumeshwar-pandey/ios-consent-sdk/releases/download/0.2.2/AnumatiConsent.xcframework.zip",
            checksum: "aa2d9d4b5caaef7edfbf2d63284c11efd62dd1d1c776559f249f1995c60ec41f"
        )
    ]
)
