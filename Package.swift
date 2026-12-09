// swift-tools-version: 5.4
import PackageDescription

let package = Package(
    name: "PAGMDTExchangeAdapter",
    platforms: [.iOS(.v13)],
    products: [
        .library(name: "PAGMDTExchangeAdapter", targets: ["PAGMDTExchangeAdapterStandard"]),
        .library(name: "PAGMDTExchangeAdapterCustom", targets: ["PAGMDTExchangeAdapter"]),
    ],
    dependencies: [
        .package(url: "https://github.com/DigitalTurbine/DTExchangeSDK-iOS-SPM.git", .exact("8.5.2")),
    ],
    targets: [
        .binaryTarget(name: "PAGMDTExchangeAdapter", url: "https://sf16-fe-tos-sg.i18n-pglstatp.com/obj/pangle-sdk-static-va/SPM/PAGMDTExchangeAdapter/8.5.2.0/revisions/f4dcd95c23f20968f88de03857113c0b71be6f64397879b06f509cc7255b7633/normalized/99c5d4cb04785a7ca511abbc0c6f60ebc8f8a3463f65297bd1b8634522966b62/PAGMDTExchangeAdapter.xcframework.zip", checksum: "f4dcd95c23f20968f88de03857113c0b71be6f64397879b06f509cc7255b7633"),
        .target(
            name: "PAGMDTExchangeAdapterStandard",
            dependencies: [
                .target(name: "PAGMDTExchangeAdapter"),
                .product(name: "DTExchangeSDK", package: "dtexchangesdk-ios-spm"),
            ]),
    ]
)
