// swift-tools-version:5.3
import PackageDescription
let package = Package(
  name: "WebexConnect",
  products: [
      .library(
          name: "WebexConnectCore",
          targets: ["WebexConnectCoreWrapper"]
      ),
      .library(
          name: "WebexConnectPush",
          targets: ["WebexConnectPush"]
      ),
        .library(
          name: "WebexConnectInAppMessaging",
          targets: ["WebexConnectInAppMessaging"]
      ),
      .library(
          name: "WebexConnectNotificationServiceExtension",
          targets: ["WebexConnectNotificationServiceExtension"]
      )
  ],
   dependencies: [
        .package(url: "https://github.com/sqlcipher/SQLCipher.swift.git", from: "4.10.0")
    ],
  targets: [
      .binaryTarget(
          name: "WebexConnectCore",
          url: "https://github.com/webex/webexconnect-ios-sdk/releases/download/3.1.1/WebexConnectCore.zip",
          checksum: "1ab0b97b880e5b335f8321a34e92ed5a93d49a29d3436a9b12718f3633d04e72"
      ),
      .binaryTarget(
          name: "WebexConnectPush",
          url: "https://github.com/webex/webexconnect-ios-sdk/releases/download/3.1.1/WebexConnectPush.zip",
          checksum: "a652f95ce45d2cab22b0210353239f339b6f582190deb485e23934dc64e4a64c"
      ),
    .binaryTarget(
          name: "WebexConnectInAppMessaging",
          url: "https://github.com/webex/webexconnect-ios-sdk/releases/download/3.1.1/WebexConnectInAppMessaging.zip",
          checksum: "f6f2fae3fe1b0afbafc293a155c17b7f6194234d11307d31057dc55c140110c8"
      ),
      .binaryTarget(
          name: "WebexConnectNotificationServiceExtension",
          url: "https://github.com/webex/webexconnect-ios-sdk/releases/download/3.1.1/WebexConnectNotificationServiceExtension.zip",
          checksum: "4555bed17792b8f8982f60f81f871d902f71f813cd9fb97a658596ac22e8c169"
      ),
      .target(
            name: "WebexConnectCoreWrapper",
            dependencies: [
                "WebexConnectCore",
                .product(name: "SQLCipher", package: "SQLCipher.swift")
            ]
        )
  ]
)
