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
            checksum: "cc510e06966cc47a4c70fc8b9b2b3dfa1c734234b9faad27540536d863683ddd"
        )
    ]
)
