# LY218

A lightweight, touch-first home interface project for the Apple iPad 2 (A1396) running iOS 9.3.5.

## Project goal

Build a customizable web-based home experience that runs in the legacy Safari/WebKit environment on iPad 2. LY218 is an application layer launched by Safari; it does **not** replace iOS, SpringBoard, the lock screen, or the boot process.

## Target device

- Device: Apple iPad 2, model A1396
- OS: iOS 9.3.5 (13G36)
- Reference viewport: 1024 × 768
- Primary orientation: landscape; portrait should remain usable where practical
- Input: touch-first, with large tap targets
- Languages: Arabic (RTL) and English (LTR)

## Compatibility requirements

Treat iOS 9.3.5 Safari/WebKit as the baseline:

- Write JavaScript in ES5-compatible syntax.
- Prefer traditional CSS layout techniques (flexbox only where verified; floats/inline-block are acceptable fallbacks).
- Do not rely on CSS Grid, backdrop-filter, Service Workers, modern PWA APIs, or heavy frameworks.
- Avoid syntax and browser APIs unavailable in legacy Safari.
- Keep assets small and loading behavior predictable.
- Test on the target iPad whenever possible; desktop emulation is not a substitute for device testing.

## Design direction

- Product name: LY218.
- Visual direction: restrained clear-glass styling using translucent RGBA surfaces, gradients, subtle borders, and soft shadows.
- Calm blue/white palette with readable contrast.
- Dashboard inspired by TV-style launchers, with clear app tiles and simple navigation.
- Arabic and English layouts must both be considered.

## Planned modules

- Home / Dashboard
- Browser launcher (opens external pages in the available browser; it is not a new browser engine)
- PDF
- Files
- Media
- Cloud

Modules may begin as interface prototypes. Do not describe a placeholder as a working feature.

## Safety and scope

- Do not modify iOS system files, SpringBoard, boot components, or firmware as part of the initial project.
- Do not introduce jailbreak steps or device modifications without an explicit, separately reviewed request and a verified recovery/backup plan.
- Do not bypass DRM, paid protections, authentication, or access controls.
- Only analyze or modify applications and assets the project owner has the right to use.
- Never claim that a feature was tested on physical hardware unless that test actually happened.

## Repository workflow

1. Read `AGENTS.md` before changing code.
2. Keep changes small and focused.
3. Preserve legacy Safari compatibility.
4. Update `CHANGELOG.md` for user-visible changes.
5. Document unimplemented modules and known limitations.
6. Before committing, inspect the diff and check for unsupported APIs/syntax.

## Current status

This repository is being initialized. The initial commit contains project guidance and documentation; it does not yet include the application implementation.

## License

No license has been selected. All rights remain with the respective rights holders unless a license is added explicitly.
