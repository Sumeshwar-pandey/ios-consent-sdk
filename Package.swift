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
            url: "https://github.com/Sumeshwar-pandey/ios-consent-sdk/releases/download/0.4.0/AnumatiConsent.xcframework.zip",
            checksum: "91979ce159af639695de7302e203c4eaae463a0188b135b5d7a7f615a69f9b3b"
        )
    ]
)
