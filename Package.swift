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
            url: "https://github.com/Unolo/UnoloIOSSDK-dist/releases/download/1.0.12/UnoloIOSSDK.xcframework.zip",
            checksum: "029cd23192a39dce3391b1731368ba1fb91accd5bbcae88ec938d481cba35ac9"
        ),
        .binaryTarget(
            name: "UnoloAttendance",
            url: "https://github.com/Unolo/UnoloIOSSDK-dist/releases/download/1.0.12/UnoloAttendance.xcframework.zip",
            checksum: "46c7f0adef4cf8c3a7bd9675f98da5ca352ca09579defffbad46a82ad92e7f7e"
        ),
        .binaryTarget(
            name: "UnoloCustomClient",
            url: "https://github.com/Unolo/UnoloIOSSDK-dist/releases/download/1.0.12/UnoloCustomClient.xcframework.zip",
            checksum: "a660fd9204bcb59d126f7f2de9ff69c2230787fb85f19c43089ec2637183d782"
        ),
        .binaryTarget(
            name: "UnoloTask",
            url: "https://github.com/Unolo/UnoloIOSSDK-dist/releases/download/1.0.12/UnoloTask.xcframework.zip",
            checksum: "29387bdc1500a1dd31f4a030d3b408f01a67ba134416705154ecbf0835d6dfbe"
        ),
    ]
)
