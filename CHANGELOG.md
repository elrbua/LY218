# Changelog

All notable project changes are recorded here.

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
