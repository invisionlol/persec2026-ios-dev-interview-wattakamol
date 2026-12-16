// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "Interview",
    products: [
        .library(name: "Interview", targets: ["Interview"])
    ],
    targets: [
        .target(name: "Interview"),
        .testTarget(name: "InterviewTests", dependencies: ["Interview"])
    ]
)
