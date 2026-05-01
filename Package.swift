// swift-tools-version:5.9
import PackageDescription

let package = Package(
    name: "objective-zip",
    platforms: [.iOS(.v14)],
    products: [
        .library(name: "objective-zip", targets: ["objective_zip"]),
    ],
    targets: [
        .target(
            name: "Minizip",
            path: "MiniZip",
            publicHeadersPath: ".",
            linkerSettings: [
                .linkedLibrary("z"),
            ]
        ),
        .target(
            name: "objective_zip",
            dependencies: ["Minizip"],
            path: "Objective-Zip",
            publicHeadersPath: "."
        ),
    ]
)
