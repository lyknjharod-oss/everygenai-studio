// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "EverygenaiStudio",
    products: [
        .library(name: "EverygenaiStudio", targets: ["EverygenaiStudio"]),
    ],
    targets: [
        .target(name: "EverygenaiStudio"),
    ]
)
