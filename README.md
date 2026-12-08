# LY218 OS

LY218 OS is an iOS application project for **iPad 2 A1396 / iOS 9.3.5**. The product name remains LY218 OS; NOVA is the visual design system.

## Approved architecture

- **UI:** HTML, CSS, JavaScript and SVG.
- **Renderer:** one local `WKWebView` hosting the Home screen and all module interfaces.
- **Native core:** Objective-C, UIKit and Foundation for lifecycle and system services.
- **Bridge:** `WKScriptMessageHandler` named `ly218`; native code validates every request.
- **Resources:** bundled locally under `Native/LY218OS/Web/`; the app UI is designed to work offline.
- **Security:** JavaScript has no direct filesystem access. Files operations must go through a dedicated native service constrained to the app sandbox.

## Repository layout

- `Native/LY218OS/` — native iOS application source.
- `Native/LY218OS/Web/index.html` — local WebView entry point.
- `Native/LY218OS/Web/css/ly218.css` — lightweight NOVA-inspired UI styles.
- `Native/LY218OS/Web/js/ly218.js` — ES5 interface logic and native bridge client.
- `Native/LY218OS/LY218HomeViewController.*` — single WKWebView root controller.
- `LY218-0.2-renamed/`, root `index.html`, `css/` and `js/` — preserved historical web preview sources; not the native app runtime.

## Target compatibility

The project keeps an iOS 9 deployment baseline and armv7 architecture for the iPad 2. The project file references Xcode 7.3.1-era settings; a compatible macOS/Xcode environment is still required to compile, sign and install the app. Development and repository maintenance can continue from Windows, but Windows alone cannot perform an Xcode build or iOS code signing.

## Current implementation status

- Native app lifecycle and window remain Objective-C/UIKit.
- Root controller now hosts the local Web UI in WKWebView.
- Local Web UI contains Home navigation, English/Arabic direction switching, a lightweight dashboard and visible module placeholders.
- A minimal bridge handshake (`ping`) is implemented.
- Added a sandboxed Objective-C Files service for listing folders, creating folders, renaming, duplicating and deleting items within the app's `Documents/LY218 Files` directory.
- Connected the WebView Files screen to those native actions through a narrow allow-listed bridge; JavaScript passes relative paths only.
- Registered the Files service source in the Xcode target and styled the Files list UI.
- The previous UIKit Files controller remains in the source tree for reference and reuse, but it is not connected to the new WebView UI. A dedicated Objective-C Files service and safe bridge actions are the next implementation step.
- PDF, Media, Cloud and Settings native integrations are not yet implemented.

## Verification status

Source and project files have been updated on the `native-ios-foundation` branch. The macOS 15.7.9 / Xcode 16.4 environment was inspected successfully. The LY218 armv7 build workflow has been added but has not yet been run; no successful Xcode build, simulator run, signed installation or physical iPad test is claimed. The resource bundle configuration and Objective-C code still require verification with a compatible Xcode toolchain and physical iPad 2.

LY218 is a normal iOS application. It does not replace SpringBoard or iOS and does not bypass the iOS sandbox or platform restrictions.

## License

No license has been selected. All rights remain with their respective rights holders unless a license is added explicitly.
