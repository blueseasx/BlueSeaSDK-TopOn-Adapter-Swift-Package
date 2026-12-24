// swift-tools-version:5.6
// The swift-tools-version declares the minimum version of Swift required to build this package.

import PackageDescription

let package = Package(
    name: "BlueSeaTopOnAdapter",
    defaultLocalization: "en",
    platforms: [.iOS(.v12)],
    products: [
        // Products define the executables and libraries a package produces, making them visible to other packages.
        .library(
            name: "BlueSeaTopOnAdapter",
            targets: ["BlueSeaTopOnAdapterTarget"]
        ),
    ],
    dependencies: [
        // Dependencies declare other packages that this package depends on.
        .package(
            url: "https://github.com/blueseasx/BlueSeaSDK-Swift-Package.git",
            exact: "1.10.1"
        ),
        .package(url: "https://github.com/topon-packages/TPNiOS_SPM.git", from: "6.5.86")
    ],
    targets: [
            // This is a wrapper target to configure various settings required by main binary target.
            .target(
                name: "BlueSeaTopOnAdapterTarget",
                dependencies: [
                    .target(name: "BlueSeaTopOnAdapter"),
                    .product(name: "BlueSeaSDK", package: "BlueSeaSDK-Swift-Package"),
                    .product(name: "TPNiOS", package: "TPNiOS_SPM"),
                ],
                path: "Sources"
            ),
            .binaryTarget(
                name: "BlueSeaTopOnAdapter",
                url: "https://sdk.cdn.blueseasx.com/ios/V1.10.1/adapter-V1.10.1.0/BlueSeaTopOnAdapter.xcframework.zip",
                checksum: "303722df28541c9f9479f346ce2d0e0b6f5da76583167cc030b5c56a1a3358e4"
            ),
        ]
)
