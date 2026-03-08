// swift-tools-version: 6.0
import PackageDescription

let package = Package(
    name: "ParaconsistentLogic",
    platforms: [
        .macOS(.v13),
        .iOS(.v16)
    ],
    products: [
        .library(
            name: "ParaconsistentLogic",
            targets: ["ParaconsistentLogic"]
        )
    ],
    targets: [
        .target(name: "ParaconsistentLogic"),
        .testTarget(
            name: "ParaconsistentLogicTests",
            dependencies: ["ParaconsistentLogic"]
        )
    ]
)
