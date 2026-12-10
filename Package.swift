// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "UnoloIOSSDK",
    platforms: [
        .iOS(.v15)
    ],
    products: [
        // Location Tracking only — links Core.
        .library(
            name: "UnoloIOSSDK",
            targets: ["UnoloIOSSDK"]
        ),
        // Attendance (full) — links Attendance + Core.
        .library(
            name: "UnoloAttendance",
            targets: ["UnoloAttendance", "UnoloIOSSDK"]
        ),
        // CustomClient — links CustomClient + Core only (CustomClient never depends on Attendance).
        .library(
            name: "UnoloCustomClient",
            targets: ["UnoloCustomClient", "UnoloIOSSDK"]
        ),
        // Task — links Task + Core only (Task never depends on Attendance or CustomClient).
        .library(
            name: "UnoloTask",
            targets: ["UnoloTask", "UnoloIOSSDK"]
        ),
    ],
    targets: [
        .binaryTarget(
            name: "UnoloIOSSDK",
            url: "https://github.com/Unolo/UnoloIOSSDK-dist/releases/download/1.0.9/UnoloIOSSDK.xcframework.zip",
            checksum: "fd984fd83be1f8e1349495d0720cb25d6ecef918f876cef3f4cb74f484215ee7"
        ),
        .binaryTarget(
            name: "UnoloAttendance",
            url: "https://github.com/Unolo/UnoloIOSSDK-dist/releases/download/1.0.9/UnoloAttendance.xcframework.zip",
            checksum: "5ce0bb5db92d911a8eecb467cbef531bed506467b9e9b1073c8f12fe8cff942d"
        ),
        .binaryTarget(
            name: "UnoloCustomClient",
            url: "https://github.com/Unolo/UnoloIOSSDK-dist/releases/download/1.0.9/UnoloCustomClient.xcframework.zip",
            checksum: "e5ed8b61675b90ac476dc7116e1c51d0b5da2a6dfe671d151c6bdb7267efbcb6"
        ),
        .binaryTarget(
            name: "UnoloTask",
            url: "https://github.com/Unolo/UnoloIOSSDK-dist/releases/download/1.0.9/UnoloTask.xcframework.zip",
            checksum: "9ecf95614902d001e99f8eb0189b952a46a3417060e131c5c9d3e0e4d725bb9e"
        ),
    ]
)
