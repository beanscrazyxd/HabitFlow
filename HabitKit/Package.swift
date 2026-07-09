// swift-tools-version:5.9
import PackageDescription

let package = Package(
    name: "HabitKit",
    platforms: [
        .iOS(.v17)
    ],
    products: [
        .library(
            name: "HabitKit",
            targets: ["HabitKit"]
        )
    ],
    targets: [
        .target(
            name: "HabitKit",
            path: "Sources/HabitKit"
        )
    ]
)
