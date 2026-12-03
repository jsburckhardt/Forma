// swift-tools-version: 6.2
import PackageDescription

let package = Package(
    name: "FormaKit",
    platforms: [.iOS(.v26), .macOS(.v15)],
    products: [
        .library(name: "FormaKit", targets: ["FormaKit"]),
    ],
    targets: [
        .target(name: "FormaKit"),
        .testTarget(name: "FormaKitTests", dependencies: ["FormaKit"]),
    ]
)
