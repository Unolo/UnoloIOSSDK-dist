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
    ],
    targets: [
        .binaryTarget(
            name: "UnoloIOSSDK",
            url: "https://github.com/Unolo/UnoloIOSSDK-dist/releases/download/1.0.7/UnoloIOSSDK.xcframework.zip",
            checksum: "0c20baccdd33948f58ce9adcd4e6f400eb236410406a0927e21765cfa401a48a"
        ),
        .binaryTarget(
            name: "UnoloAttendance",
            url: "https://github.com/Unolo/UnoloIOSSDK-dist/releases/download/1.0.7/UnoloAttendance.xcframework.zip",
            checksum: "7fd1866245f76a3676aae402c5c5beb330f3ad0146697b50f75b0eaa1ebb98cf"
        ),
        .binaryTarget(
            name: "UnoloCustomClient",
            url: "https://github.com/Unolo/UnoloIOSSDK-dist/releases/download/1.0.7/UnoloCustomClient.xcframework.zip",
            checksum: "69574301bcbcad5b7eeb3255304c9bfa16e0e2c50c8effa802edae3083730162"
        ),
    ]
)
