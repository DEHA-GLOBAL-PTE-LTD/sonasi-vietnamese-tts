// swift-tools-version: 6.0
import PackageDescription

let package = Package(
    name: "SonasiVietnameseKit",
    platforms: [.macOS(.v14), .iOS(.v17)],
    products: [.library(name: "SonasiVietnameseKit", targets: ["SonasiVietnameseKit"])],
    dependencies: [
        .package(url: "https://github.com/DEHA-GLOBAL-PTE-LTD/onnxruntime-swift-package-manager", exact: "1.24.2-sonasi.1"),  // bản sao riêng: repo Microsoft đã bị gỡ (11/2026)
    ],
    targets: [
        .binaryTarget(name: "CSeaG2P", path: "Frameworks/CSeaG2P.xcframework"),
        .target(name: "SonasiVietnameseKit", dependencies: [
            "CSeaG2P",
            .product(name: "onnxruntime", package: "onnxruntime-swift-package-manager"),
        ], swiftSettings: [
            // Debug của app host sẽ không tối ưu Swift (RTF gấp đôi); thư viện này là vòng lặp số học nên luôn -O.
            .unsafeFlags(["-O"], .when(configuration: .debug)),
        ]),
        .executableTarget(name: "SonasiBench", dependencies: ["SonasiVietnameseKit"]),
        .testTarget(name: "SonasiVietnameseKitTests", dependencies: ["SonasiVietnameseKit"]),
    ]
)
