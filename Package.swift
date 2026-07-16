// swift-tools-version: 6.2
import PackageDescription

let package = Package(
    name: "AsyncTimelineProvider",
    // Matches TimelineProvider's own availability:
    // https://developer.apple.com/documentation/widgetkit/timelineprovider
    platforms: [
        .iOS(.v14),
        .macOS(.v11),
        .macCatalyst(.v14),
        .watchOS(.v9),
        .visionOS(.v26)
    ],
    products: [
        .library(name: "AsyncTimelineProvider", targets: ["AsyncTimelineProvider"])
    ],
    targets: [
        .target(name: "AsyncTimelineProvider")
    ],
    swiftLanguageModes: [.v6]
)
