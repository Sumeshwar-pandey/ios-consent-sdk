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
            url: "https://github.com/Sumeshwar-pandey/ios-consent-sdk/releases/download/0.3.1/AnumatiConsent.xcframework.zip",
            checksum: "966e8644701850e9faca26e9022b2b57dba734c22af7323a539dea97861babf5"
        )
    ]
)
