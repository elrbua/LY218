# AGENTS.md — LY218 contributor instructions

## Mission
Develop LY218 OS as a native iOS application for iPad 2 A1396 running iOS 9.3.5. The existing web interface is retained for visual preview and design review only.

## Native compatibility baseline
- Use Objective-C and UIKit as the initial native implementation.
- Keep the deployment target compatible with iOS 9.3.5 and investigate the 32-bit armv7 build requirement for iPad 2.
- Avoid APIs introduced after iOS 9 unless guarded with availability checks and a tested fallback.
- Keep memory and rendering costs low for the iPad 2 hardware.
- Use touch-first controls and support Arabic RTL and English LTR.
- Preserve the product name LY218 OS. NOVA is the design-system name only.

## Architecture and scope
- Native application entry point, app delegate, navigation shell, home screen, and independently implemented app modules belong under Native/LY218OS/.
- The root web interface is preview-only; do not treat it as the app runtime or as proof of native features.
- Browser is an external link/search launcher unless a separately justified native browser implementation is approved.
- PDF, Files, Media, and Cloud must remain clearly marked as placeholders until implemented and tested on iOS 9.3.5.
- The app runs within iOS. Do not claim it replaces SpringBoard, alters the lock screen, modifies firmware, or changes boot behavior.
- Do not add jailbreak, exploit, or system-patching instructions without a separate explicit request and safety review.
- Never bypass DRM, licensing, authentication, or access controls.

## Implementation practices
1. Inspect existing files before editing and preserve user work.
2. Prefer native system frameworks and small dependencies.
3. Handle unavailable functionality visibly; never make placeholder controls appear functional.
4. Keep secrets, signing identities, provisioning profiles, and machine-specific paths out of the repository.
5. Update README and CHANGELOG when behavior, setup, compatibility, or limitations change.

## Verification
- Verify source syntax and project settings.
- Build with a toolchain capable of targeting iOS 9.3.5 and 32-bit armv7.
- Test layout at 1024 × 768 and portrait orientation, Arabic RTL and English LTR, navigation, touch targets, and memory behavior.
- If physical iPad testing is unavailable, state that clearly. Do not claim hardware verification based on desktop inspection.

## Git discipline
- Do not force-push or rewrite history.
- Do not delete user files or overwrite existing work without inspecting it first.
- Use focused commit messages.
- Summarize changed files, verification performed, and remaining risks in the final report.
