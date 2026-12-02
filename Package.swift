// swift-tools-version: 6.0

import PackageDescription

let package = Package(
    name: "Rectangle",
    defaultLocalization: "en",
    platforms: [
        .macOS(.v14)
    ],
    products: [
        .executable(name: "Rectangle", targets: ["Rectangle"])
    ],
    dependencies: [
        .package(url: "https://github.com/rxhanson/MASShortcut", revision: "b92c12ab2af951fb093b038320639b4b30df51de")
    ],
    targets: [
        .executableTarget(
            name: "Rectangle",
            dependencies: [
                .product(name: "MASShortcut", package: "MASShortcut")
            ],
            path: "Rectangle",
            exclude: [
                "Assets.xcassets",
                "AppIcon.icon",
                "Base.lproj",
                "mul.lproj",
                "Localizable.xcstrings",
                "Logging/LogViewer.storyboard",
                "Popover/MessageView.xib",
                "Info.plist",
                "InternetAccessPolicy.plist",
                "Rectangle.entitlements",
                "RectangleRelease.entitlements",
                "Rectangle-Bridging-Header.h"
            ],
            swiftSettings: [
                .unsafeFlags([
                    "-import-objc-header", "Rectangle/Rectangle-Bridging-Header.h"
                ])
            ],
            linkerSettings: [
                .unsafeFlags([
                    "-Xlinker", "-rpath", "-Xlinker", "@executable_path/../Frameworks"
                ])
            ]
        ),
        .testTarget(
            name: "RectangleTests",
            dependencies: ["Rectangle"],
            path: "RectangleTests",
            exclude: [
                "Info.plist",
                "BandTilingTests.swift",
                "BlurMaterialTests.swift",
                "CooperativeResizeExecutionTests.swift",
                "CooperativeResizeTests.swift",
                "DefaultsAndConfigTests.swift",
                "DisplayTransferTests.swift",
                "EnhancedUITests.swift",
                "GridTilingTests.swift",
                "HalfSplitCornerCalculationTests.swift",
                "JSONDefaultTests.swift",
                "NewWindowActionTests.swift",
                "ScreenAndDisplayTests.swift",
                "ShortcutRecordingObserverTests.swift",
                "ShortcutTests.swift",
                "SnappingTests.swift",
                "StackAndOverlapTests.swift",
                "TodoModeTests.swift",
                "VerticalActionTests.swift",
                "WindowAnimationTests.swift",
                "WindowCalculationTests.swift",
                "WindowSizeConstraintTests.swift"
            ],
            sources: [
                "GreenButtonGridTests.swift"
            ],
            swiftSettings: [
                .unsafeFlags([
                    "-import-objc-header", "Rectangle/Rectangle-Bridging-Header.h",
                    "-F", "/Library/Developer/CommandLineTools/Library/Developer/Frameworks"
                ])
            ],
            linkerSettings: [
                .unsafeFlags([
                    "-F", "/Library/Developer/CommandLineTools/Library/Developer/Frameworks",
                    "-Xlinker", "-rpath", "-Xlinker", "/Library/Developer/CommandLineTools/Library/Developer/Frameworks"
                ])
            ]
        )
    ],
    swiftLanguageModes: [.v5]
)
