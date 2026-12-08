# Changelog

All notable project changes are recorded here.

## [Native Build Diagnostics] - 2026-12-08

### Added
- Added `.github/workflows/native-ios-build.yml` to inspect Xcode, attempt an unsigned iOS device build restricted to armv7 on an Intel macOS runner, and upload build diagnostics.
- Corrected Xcode project membership for the Objective-C Files service, WebKit framework, and bundled Web UI resources.

### Verification status
- Workflow and project configuration changes are committed to `native-ios-foundation`.
- The native build workflow has not yet run; armv7 support in the installed Xcode 16.4 toolchain remains to be confirmed by its build log.

## [WebView Foundation 0.2] - 2026-12-08

### Changed
- Adopted the approved WebView-first architecture: all user-facing screens are rendered in one local WKWebView.
- Replaced the native UIKit Home screen implementation with a single WKWebView root controller.
- Added local HTML, CSS and ES5 JavaScript resources under Native/LY218OS/Web/ and included the Web folder in the Xcode resource phase.
- Added a minimal WKScriptMessageHandler bridge with a ping handshake; unsupported actions are rejected.
- Updated contributor instructions and README to reflect the approved architecture and preserve historical web preview sources.

### Status and limitations
- The previous UIKit Files controller remains preserved but is not yet connected to the WebView interface.
- Dedicated Objective-C Files service and validated file-operation bridge actions are the next implementation step.
- No Xcode build, simulator test, signing, installation or physical iPad 2 test has been performed.

## [Native Foundation 0.1] - 2026-12-08

### Added
- Expanded the native Files module with current-folder search, multi-selection, rename, duplicate, move-to-parent, and confirmation-protected deletion.
- Implemented the first native Files module using Objective-C/UIKit.
- Added app-private LY218 Files storage, folder creation and navigation, document import through the iOS document picker, and file preview through Quick Look/document interaction.
- Connected the Home screen Files tile to the native Files controller and linked QuickLook.framework.
- Started the native iOS track in Native/LY218OS/ using Objective-C and UIKit.
- Added the UIApplication entry point, app delegate, navigation shell, native Home screen, and module placeholder controller.
- Added native launch tiles for Browser, PDF Reader, Files, Media, LY218 Cloud, and Settings.
- Retained the web interface as a visual preview only.

### Compatibility and status
- Target remains iPad 2 A1396 on iOS 9.3.5.
- Xcode 7.3.1 with the iOS 9.3 SDK is identified as the historical toolchain baseline.
- No Xcode build, signing, installation, simulator test, or physical-device test has yet been verified.
- Native modules other than the initial shell remain placeholders.

## [LY218 OS 0.1] - 2026-12-07

### Added
- Applied the NOVA Design System 1.0 visual refresh to the LY218 OS web preview.
- Added a layered LY218 brand mark, refined translucent glass panels, subtle fixed highlights, and the White / Ice Blue / Silver palette.
- Reworked the web preview dashboard with a live local clock/date, clearly unconnected weather placeholder, Quick Apps, App Library entry point, and favourites dock.
- Improved Arabic RTL layout and retained English LTR support.

### Compatibility
- Used conservative CSS without backdrop-filter, CSS Grid, custom properties, or continuous animation.
- Kept existing ES5 preview behavior, module navigation, preferences, Demo Mode, and Device Test Lab.
- Physical iPad 2 A1396 testing remains outstanding.

## [0.4] - 2026-12-07

### Added
- Added a Device Test Lab with viewport and browser diagnostics plus manual PASS/FAIL records.
- Added a persistent Demo Mode setting and visible demo indicator.
- Added an explicit warning that physical target-device verification is not automatic.

### Compatibility
- Kept JavaScript ES5-compatible and CSS conservative for legacy iOS Safari.
- Physical iPad 2 testing remains outstanding.

## [0.3] - 2026-12-07

### Added
- Added a lightweight SVG browser-tab icon and theme-color metadata.
- Persisted language and dark-mode preferences when browser localStorage is available.
- Improved keyboard focus visibility and narrow-screen layout behavior.
- Updated the displayed application version to 0.3.

### Compatibility
- Kept JavaScript in ES5 syntax and CSS within the legacy Safari compatibility approach.
- Physical iPad 2 testing remains outstanding.

## [Unreleased]
- Native PDF, Files, Media, Cloud, and Settings functionality must be implemented and verified before being described as complete.
