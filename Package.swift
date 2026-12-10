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
            url: "https://github.com/Unolo/UnoloIOSSDK-dist/releases/download/1.0.8/UnoloIOSSDK.xcframework.zip",
            checksum: "e81d1c03bf4a47e2739763f07960617e944a8a8660ffb96b307b8d91568dede7"
        ),
        .binaryTarget(
            name: "UnoloAttendance",
            url: "https://github.com/Unolo/UnoloIOSSDK-dist/releases/download/1.0.8/UnoloAttendance.xcframework.zip",
            checksum: "d0b3d0d1ad2b6e0ebab42b3ec81cc29baeef9e28cbb51764359faf2622e4f0cf"
        ),
        .binaryTarget(
            name: "UnoloCustomClient",
            url: "https://github.com/Unolo/UnoloIOSSDK-dist/releases/download/1.0.8/UnoloCustomClient.xcframework.zip",
            checksum: "d6db182365782d88a30dcdbe101053296270818a3a12e4b9291da2aea62f97c3"
        ),
        .binaryTarget(
            name: "UnoloTask",
            url: "https://github.com/Unolo/UnoloIOSSDK-dist/releases/download/1.0.8/UnoloTask.xcframework.zip",
            checksum: "df0d3577734255997b63e59449b41e8dd83e2c84a67366a94af445f763472364"
        ),
    ]
)
