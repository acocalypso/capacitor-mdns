// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "DevioartsCapacitorMdns",
    platforms: [.iOS(.v16)],
    products: [
        .library(
            name: "DevioartsCapacitorMdns",
            targets: ["mDNSPlugin"])
    ],
    dependencies: [
        .package(url: "https://github.com/ionic-team/capacitor.git", from: "9.0.0")
    ],
    targets: [
        .target(
            name: "mDNSPlugin",
            dependencies: [
                .product(name: "Capacitor", package: "capacitor"),
                .product(name: "Cordova", package: "capacitor")
            ],
            path: "ios/Sources/mDNSPlugin"),
        .testTarget(
            name: "mDNSPluginTests",
            dependencies: ["mDNSPlugin"],
            path: "ios/Tests/mDNSPluginTests")
    ]
)
