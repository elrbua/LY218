# LY218 OS

LY218 OS is being developed as a **native iOS application** for Apple iPad 2 A1396 running iOS 9.3.5. The existing GitHub Pages/web interface is retained for visual preview and design review only; it is not the native runtime.

## Native development track
- Source folder: Native/LY218OS/
- Language and UI framework: Objective-C and UIKit.
- Intended device: iPad 2 A1396 (GSM), iOS 9.3.5.
- UI reference: 1024 × 768, landscape-first, with portrait support.
- Product name: **LY218 OS**. NOVA remains the visual design-system name.

## Toolchain baseline
Apple's archived Xcode 7.3.1 release notes specify the iOS 9.3 SDK and require OS X 10.11 or later. This is the historical toolchain baseline to investigate for this target. The actual build host, signing identity, provisioning profile, and device installation path still need confirmation. See [Xcode 7.3.1 Release Notes](https://developer.apple.com/library/archive/documentation/Xcode/Conceptual/RN-Xcode-Archive/Chapters/xc7_release_notes.html).

Apple identifies A1396 as the iPad 2 Wi-Fi + Cellular GSM model and documents its 1024 × 768 display and A5 chip: [Identify your iPad model](https://support.apple.com/en-us/108043), [iPad 2 technical specifications](https://support.apple.com/en-ie/111990).

## Current native foundation
- UIApplication entry point and app delegate.
- UIKit window and navigation-controller shell.
- Responsive NOVA-inspired native Home screen with live clock/date and six launch tiles.
- Settings screen with locally persisted dark-mode and language preferences (full localization is not yet implemented).
- Native Files module: app-sandbox storage, folder creation/navigation, document import, Quick Look/document-interaction previews, current-folder search, multi-selection, rename, duplicate, move-to-parent, and confirmed deletion.
- Native placeholder screens for PDF Reader, Media, and Cloud.
- Browser tile opens an external website through the system URL handler; it is not an embedded browser engine.

These are foundational source files, not a completed product. Dedicated PDF Reader, media playback, cloud integration, full localization, moving to arbitrary folders, richer file metadata/sorting, icon assets, and further native equivalents of the NOVA visual design remain to be implemented and tested. The Files module source is committed but still requires a compatible Xcode build and iPad 2 verification.

## Web preview
- index.html — web preview entry point.
- css/ly218.css — NOVA visual preview.
- js/ly218.js — legacy Safari preview behavior.

The web preview must not be represented as the native app or as proof of native functionality.

## Build and verification status
No successful Xcode build, simulator run, signed installation, or physical iPad test has been recorded yet. Recent source changes have only been committed to GitHub; they have not been compiled. Before producing an installable build, create/verify an Xcode project with an iOS 9.0 deployment target and the required 32-bit armv7 architecture, then build using a compatible historical Xcode/macOS environment. Confirm signing and provisioning separately.

Do not claim that LY218 replaces SpringBoard, iOS, the lock screen, or device firmware. It is a native application running within iOS and its normal sandbox and permissions.

## License
No license has been selected. All rights remain with the respective rights holders unless a license is added explicitly.
