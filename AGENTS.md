# AGENTS.md — LY218 contributor instructions

## Mission
Develop **LY218 OS** for iPad 2 A1396 running iOS 9.3.5. NOVA is the visual design-system name only.

## Approved architecture
- All user-facing screens and module interfaces are HTML, CSS, JavaScript and SVG rendered in one local **WKWebView**.
- The web interface is bundled under `Native/LY218OS/Web/`; it must work offline and must not depend on GitHub Pages.
- Objective-C, UIKit and Foundation provide the application lifecycle, native services and device integrations.
- JavaScript communicates through a narrowly scoped `WKScriptMessageHandler` named `ly218`. Validate every message, action, argument and path on the native side.
- JavaScript must never receive arbitrary filesystem paths or direct filesystem access. File operations must be implemented by a dedicated Objective-C service with sandbox-boundary checks.
- Keep unsupported modules visibly marked as placeholders. Never imply that an unimplemented bridge action works.
- Use local bundle resources for the app UI. Do not silently load the production UI from a remote website.

## Compatibility baseline
- Objective-C and UIKit; deployment target iOS 9.0 or later, compatible with iOS 9.3.5.
- iPad 2 requires 32-bit armv7 support. Verify with a compatible Xcode/macOS toolchain.
- WKWebView is available from iOS 8; avoid newer APIs unless guarded with a tested fallback.
- Optimize for A5 / limited memory: avoid expensive blur, large animations, excessive DOM nodes and repeated WebView instances.
- Support touch-first layouts at 1024 × 768 and portrait, Arabic RTL and English LTR.
- Do not claim LY218 replaces SpringBoard, iOS, the lock screen, firmware or the device boot process. It remains a normal sandboxed iOS application.

## Implementation practices
1. Inspect existing files and compare duplicates before editing; preserve useful user work.
2. Prefer native system frameworks and small dependencies.
3. Keep secrets, signing identities, provisioning profiles and machine-specific paths out of the repository.
4. Update README and CHANGELOG when behavior, setup, compatibility or limitations change.
5. Keep the root web preview and historical `LY218-0.2-renamed/` copy intact unless a separate review proves a safe removal.

## Verification
- Verify Objective-C source syntax, JavaScript ES5 syntax, project resource membership and project settings.
- Build with a toolchain capable of targeting iOS 9.3.5 and armv7.
- Test local resource loading, bridge allow-list behavior, 1024 × 768, portrait, RTL/LTR, touch targets and memory on the actual iPad.
- If physical iPad testing is unavailable, state that clearly. Never claim desktop inspection is hardware verification.

## Git discipline
- Work on `native-ios-foundation`.
- Do not force-push or rewrite history.
- Do not delete user files or overwrite existing work without inspecting it.
- Use focused commits and summarize changed files, verification and remaining risks.
