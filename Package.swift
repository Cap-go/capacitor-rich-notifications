// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "CapgoCapacitorRichNotifications",
    platforms: [.iOS(.v16)],
    products: [
        .library(
            name: "CapgoCapacitorRichNotifications",
            targets: ["RichNotificationsPlugin"])
    ],
    dependencies: [
        .package(url: "https://github.com/ionic-team/capacitor.git", from: "9.0.0")
    ],
    targets: [
        .target(
            name: "RichNotificationsPlugin",
            dependencies: [
                .product(name: "Capacitor", package: "capacitor")
            ],
            path: "ios/Sources/RichNotificationsPlugin",
            linkerSettings: [
                .linkedFramework("UserNotifications")
            ]),
        .testTarget(
            name: "RichNotificationsPluginTests",
            dependencies: ["RichNotificationsPlugin"],
            path: "ios/Tests/RichNotificationsPluginTests")
    ]
)
