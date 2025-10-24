// swift-tools-version: 5.10
import PackageDescription

let package = Package(
    name: "AppCore",
    platforms: [.iOS(.v16)],
    products: [.library(name: "AppCore", targets: ["AppCore"])],
    dependencies: [
        .package(path: "../Domain"),
        .package(path: "../Data")
    ],
    targets: [
        .target(name: "AppCore", dependencies: ["Domain", "Data"]),
        .testTarget(name: "AppCoreTests", dependencies: ["AppCore"])
    ]
)
