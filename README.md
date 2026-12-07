# LY218

A lightweight, touch-first home interface for the Apple iPad 2 (A1396), targeting iOS 9.3.5 and its legacy Safari/WebKit browser.

## Current version

Version 0.4 adds a Device Test Lab with manual PASS/FAIL checks, browser environment diagnostics, and a user-controlled Demo Mode. Preferences and test records use best-effort localStorage.

## Version 0.4 features

- Open **Settings → Device Test Lab** to inspect viewport and browser details and record manual test results.
- The lab does not infer the iPad model from the user-agent string. Physical iPad 2 A1396 verification remains a manual device test.
- **Demo Mode** adds a visible demo indicator. It is a presentation mode only and does not provide native iOS capabilities.
- Browser remains a link/search launcher. PDF, Files, Media, and Cloud remain prototypes.
- Clearing Safari website data may remove locally stored preferences and test results.

## Application files

The application entry point is `index.html` in the repository root. Its styles and scripts are stored in:

- `css/ly218.css`
- `js/ly218.js`

Open the project through Safari on the target iPad or serve the repository root as a static website. No build step is currently documented.

## Target device and compatibility

- Device: Apple iPad 2, model A1396
- OS target: iOS 9.3.5 (13G36)
- Reference viewport: 1024 × 768
- Primary orientation: landscape; portrait should remain usable where practical
- Input: touch-first, with large tap targets
- Languages: Arabic (RTL) and English (LTR)

Treat iOS 9.3.5 Safari/WebKit as the compatibility baseline. JavaScript should remain ES5-compatible, and CSS/browser features must be supported by the legacy browser. Desktop testing has been reported as successful by the project owner. Physical-device testing is still required; desktop testing alone does not establish compatibility.

## Project scope

LY218 is a web application launched by Safari. It does **not** replace iOS, SpringBoard, the lock screen, or the boot process. Do not describe placeholder modules as functional features.

The initial project direction includes a home dashboard and planned launcher modules such as Browser, PDF, Files, Media, and Cloud. Their implementation status must be checked in the application before treating any module as complete.

## Design direction

- Product name: LY218
- Restrained clear-glass styling using translucent RGBA surfaces, gradients, subtle borders, and soft shadows
- Calm blue/white palette with readable contrast
- Dashboard inspired by TV-style launchers, with clear app tiles and simple navigation
- Arabic and English layouts

## Repository workflow

1. Read `AGENTS.md` before changing code.
2. Keep changes small and focused.
3. Preserve legacy Safari compatibility.
4. Update `CHANGELOG.md` for user-visible changes.
5. Document unimplemented modules and known limitations.
6. Inspect changes and check for unsupported APIs/syntax before committing.

## Safety and scope

- Do not modify iOS system files, SpringBoard, boot components, or firmware as part of this project.
- Do not introduce jailbreak steps or device modifications without a separately reviewed request and a verified recovery/backup plan.
- Do not bypass DRM, paid protections, authentication, or access controls.
- Only analyze or modify applications and assets the project owner has the right to use.
- Never claim that a feature was tested on physical hardware unless that test actually happened.

## License

No license has been selected. All rights remain with the respective rights holders unless a license is added explicitly.
