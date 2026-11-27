// swift-tools-version: 6.2
import PackageDescription

let package = Package(
  name: "InspectorRepro",
  platforms: [.macOS(.v15)],
  targets: [
    .executableTarget(name: "InspectorRepro")
  ]
)
