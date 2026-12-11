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
            url: "https://github.com/Unolo/UnoloIOSSDK-dist/releases/download/1.0.11/UnoloIOSSDK.xcframework.zip",
            checksum: "40d0573275cc8f429bc0b9203cbfe4eef3e379955199bce168a42dbb26cd6a02"
        ),
        .binaryTarget(
            name: "UnoloAttendance",
            url: "https://github.com/Unolo/UnoloIOSSDK-dist/releases/download/1.0.11/UnoloAttendance.xcframework.zip",
            checksum: "d8c6e3e7163b405bb72e02d548844820a6ac0849798284e41d64d7f752f5cbe7"
        ),
        .binaryTarget(
            name: "UnoloCustomClient",
            url: "https://github.com/Unolo/UnoloIOSSDK-dist/releases/download/1.0.11/UnoloCustomClient.xcframework.zip",
            checksum: "d4f36cd1107c1773467e0bd6beb7fa85b97cb10bf1931224ae28b9cd8e3e5e43"
        ),
        .binaryTarget(
            name: "UnoloTask",
            url: "https://github.com/Unolo/UnoloIOSSDK-dist/releases/download/1.0.11/UnoloTask.xcframework.zip",
            checksum: "1d1be0d33822442292808bdcacd954738c1d90a915be4c3b5c922e712deacc15"
        ),
    ]
)
