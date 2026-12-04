// swift-tools-version:5.9
import PackageDescription

let package = Package(
    name: "hijri",
    platforms: [.macOS(.v12)],
    targets: [.executableTarget(name: "hijri", path: "Sources/hijri")]
)
