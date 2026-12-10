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
            url: "https://github.com/Unolo/UnoloIOSSDK-dist/releases/download/1.0.10/UnoloIOSSDK.xcframework.zip",
            checksum: "5beb14f5cebe65826d0b2ccd86d352747dcd6e5ea9b47849477bc3fc01a0af20"
        ),
        .binaryTarget(
            name: "UnoloAttendance",
            url: "https://github.com/Unolo/UnoloIOSSDK-dist/releases/download/1.0.10/UnoloAttendance.xcframework.zip",
            checksum: "d2ea9ed6e2230307502c7c85ac77162f7b6a984234b45581636e57caaef9e1cd"
        ),
        .binaryTarget(
            name: "UnoloCustomClient",
            url: "https://github.com/Unolo/UnoloIOSSDK-dist/releases/download/1.0.10/UnoloCustomClient.xcframework.zip",
            checksum: "56f24c48b9e1e9ee1b1fdd64955a0be847e8e497e7cf0a67fd0a11008fe02bab"
        ),
        .binaryTarget(
            name: "UnoloTask",
            url: "https://github.com/Unolo/UnoloIOSSDK-dist/releases/download/1.0.10/UnoloTask.xcframework.zip",
            checksum: "2218587fbc1b562d5f00f479b0e51a7643b1d4b87b335da172eaac8f4529520b"
        ),
    ]
)
