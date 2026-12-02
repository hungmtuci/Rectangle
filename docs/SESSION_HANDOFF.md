# Rectangle (Custom Fork) — Session Handoff

- **Updated:** 2026-12-02 13:52 +07:00
- **Machine:** iMac (`hunglx`, macOS 27.2.1 build 26B131, arm64, Swift 6.4.2 CLT + `MacOSX26.5.sdk`)
- **Branch:** `main` (pushed to `origin` = `git@github.com:hungmtuci/Rectangle.git`; `upstream` = `https://github.com/rxhanson/Rectangle.git`, never pushed)
- **Installed App:** `/Applications/Rectangle.app` v`2.1.4-custom` (Build `116`, Universal Binary `x86_64 arm64`, bundle ID `com.knollsoft.Rectangle`, ad-hoc signed, live PID `24545`)

## Completed Work (`docs/WORK_ORDER_2026-12-02_upstream-sync.md`)

### R1 — Upstream Sync (`5bf7b07`)
- Merged 43 commits from `upstream/main` (`634b790`, upstream v2.0.5) via `git merge` (no rebase) preserving every custom feature:
  - Green-Button Layout Grid popover (`GreenButtonGridGeometry`, `GreenButtonGridPanel`, `GreenButtonManager`) + thread-safe `CGEventTap` snapshot
  - Option+key / Option+Tab shortcuts (`WindowActionShortcutView`, `MASShortcutViewRepresentable`, `ShortcutManager`)
  - GitHub auto-updater (`GitHubSoftwareUpdater`, `AppDelegate`)
  - "Khởi động cùng macOS" & "Bật bảng này khi khởi động" options bar + `LaunchOnLogin` sync
  - `@rpath` linked-framework copy in `build_rectangle.sh` + Universal Binary (`arm64` + `x86_64`) build support
  - `Localizable.xcstrings` merged programmatically (`398` total keys = `379` upstream + `19` custom, `242` Vietnamese strings preserved)
- Updated `Package.swift` (`MASShortcut` revision `b92c12ab...`, SwiftPM test exclusions) and `RectangleTests/GreenButtonGridTests.swift` (`DiagnosticTrace` rename).
- **Tests:** All 22 `RectangleTests` files compiled and executed against the merged `Rectangle` module via CLT XCTest harness: **826 passed, 0 failed, 2 skipped** (upstream explicit `XCTSkip` flaky tests in `ConfigImportTests`), covering all 12 `GreenButtonGridTests` and upstream fixes (`#1971`, `#1961`, `#1960`, `#1913`, `#1962`, `#1968`, `#1904`).
- **Build:** `SDKROOT=/Library/Developer/CommandLineTools/SDKs/MacOSX26.5.sdk swift build --build-system native -c release` passed with 0 errors and 0 Swift warnings for both `arm64` and `x86_64`.

### R2 — Release & Deploy (`2.1.4-custom`, Build `116`)
- Bumped `build_rectangle.sh` (`2.1.3-custom (115)` → `2.1.4-custom (116)`) and `Rectangle/GitHubSoftwareUpdater.swift` fallback version string.
- Built Universal Binary (`x86_64 arm64`) via `./build_rectangle.sh --install`, installed to `/Applications/Rectangle.app`, removed stray `~/dev/Rectangle.app`.
- **Measurements (on-machine):**
  - Baseline v2.1.3-custom (16d uptime, PID `1389`): `54 MB` footprint (peak `63 MB`), `#PORTS 477`, `#TH 10`, `0.0%` CPU.
  - Upgraded v2.1.4-custom (PID `24545`, 60s idle): **`0.033%` CPU** (`0.020s / 60.01s`), **`24 MB` footprint** (peak `26 MB`), `#PORTS 207`, `#TH 3`.
- **Launch at login:** Verified via `sfltool dumpbtm` (`Disposition: [enabled, allowed, notified]`, `2.com.knollsoft.Rectangle`, `/Applications/Rectangle.app`, `launchOnLogin = 1`).
- **Resources:** Verified `242` localized entries in `/Applications/Rectangle.app/Contents/Resources/vi.lproj/Localizable.strings`.

## Pending Owner Action
- Ad-hoc code signing changed CDHash on rebuild → toggle **Privacy & Security → Accessibility** OFF → ON for **Rectangle**, then smoke-test live hotkeys (halves/thirds/sixths, move to next display, center third, Terminal resize, Green-Button hover popover).
- Note: Full native `swift test` / Xcode `XCTest` runner requires `Xcode.app` (not installed on this iMac; verified via CLT XCTest harness instead).
