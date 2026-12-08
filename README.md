# LY218 OS

A lightweight, touch-first web home interface for the Apple iPad 2 (A1396), targeting iOS 9.3.5 and its legacy Safari/WebKit browser.

## Current version

**LY218 OS 0.1** introduces the NOVA Design System 1.0 visual refresh. NOVA is the design-system name; the product and interface remain **LY218 OS**.

## NOVA Design System 1.0

- Refined Liquid Glass visual language using translucent RGBA layers, restrained gradients, fine highlights, rounded surfaces, and soft shadows.
- White, Ice Blue, and Silver palette with improved text contrast.
- Landscape-first dashboard for the 1024 × 768 reference viewport, with a responsive portrait/mobile fallback.
- Home dashboard includes a live local clock/date, a weather connection placeholder, Quick Apps, App Library entry point, and floating-style favourites dock.
- Arabic RTL and English LTR layouts.
- No backdrop-filter, CSS Grid, large UI frameworks, or continuous animation; styles remain conservative for legacy Safari and iPad 2 resources.

## Current modules and limitations

- Browser is a link/search launcher and uses the browser engine supplied by iOS 9 Safari; it is not a replacement browser engine.
- PDF, Files, Media, and Cloud remain prototypes until their functionality is implemented and verified.
- Weather is explicitly marked not connected; no forecast or device sensor data is fabricated.
- The web interface cannot read native battery or Wi-Fi status from Safari, so no simulated system battery/network readings are presented as real device status.
- Device Test Lab and Demo Mode remain available under Settings.

## Application files

- `index.html` — application entry point and LY218 OS home structure.
- `css/ly218.css` — NOVA 1.0 visual system.
- `js/ly218.js` — ES5 application behavior and modules.

Open the project through Safari on the target iPad or serve the repository root as a static website. No build step is currently documented.

## Target device and compatibility

- Device: Apple iPad 2, model A1396
- OS target: iOS 9.3.5 (13G36)
- Reference viewport: 1024 × 768
- Primary orientation: landscape; portrait remains usable where practical
- Input: touch-first
- Languages: Arabic (RTL) and English (LTR)

JavaScript must remain ES5-compatible. CSS/browser features must be supported by legacy iOS 9 Safari/WebKit. Desktop testing does not establish physical-device compatibility; test on the actual iPad before claiming hardware verification.

## Scope and safety

LY218 OS is a browser-hosted interface, not an iOS replacement. It does not replace SpringBoard, the lock screen, or the boot process, and it does not modify firmware. Do not describe placeholder modules as functional features.

## Repository workflow

Read `AGENTS.md` before changing code. Preserve existing behavior, use relative asset paths, update CHANGELOG, and check compatibility before committing.

## License

No license has been selected. All rights remain with the respective rights holders unless a license is added explicitly.
