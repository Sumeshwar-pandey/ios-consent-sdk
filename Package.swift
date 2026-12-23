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
            url: "https://github.com/Sumeshwar-pandey/ios-consent-sdk/releases/download/0.5.0/AnumatiConsent.xcframework.zip",
            checksum: "1c3083386132f68a8f1e71773a24a1cf0855582e920657d0e046699f98889d42"
        )
    ]
)
