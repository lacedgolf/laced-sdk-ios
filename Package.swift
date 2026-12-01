// swift-tools-version: 5.9
//
// LacedSDK 0.1.0 as a Swift package. In Xcode: File > Add Package
// Dependencies, enter this package's URL, and pick the version.
//
// The checksum pins this exact build: Swift Package Manager refuses a download
// that does not match it.
//
import PackageDescription

let package = Package(
    name: "LacedSDK",
    platforms: [.iOS(.v16)],
    products: [
        .library(name: "LacedSDK", targets: ["LacedSDK"])
    ],
    targets: [
        .binaryTarget(
            name: "LacedSDK",
            url: "https://lacedsdk-downloads-764375485516.us-central1.run.app/releases/0.1.0/LacedSDK-0.1.0.xcframework.zip",
            checksum: "9ee789cfb03c36af7b3433197729d634c9ec2b50e8f25efe65a768ad13f5f06e"
        )
    ]
)
