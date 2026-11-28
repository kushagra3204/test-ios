// swift-tools-version: 5.9
import PackageDescription

let package = Package(
    name: "VodacomAppointment",
    platforms: [
        .iOS(.v16)
    ],
    products: [
        // xtool packages library products that contain an `@main` App as an iOS app.
        .library(name: "VodacomAppointment", targets: ["VodacomAppointment"])
    ],
    targets: [
        .target(name: "VodacomAppointment"),
        .testTarget(
            name: "VodacomAppointmentTests",
            dependencies: ["VodacomAppointment"]
        )
    ]
)
