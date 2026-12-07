# LY218 — Home 0.2

**Target device:** iPad 2 (A1396), iOS 9.3.5 (13G36)  
**Build type:** lightweight web-based home interface; not an iOS firmware or SpringBoard replacement.

## What's new in 0.2
- Added working in-app module navigation and Home/Back navigation.
- Added Browser launchpad with URL opening and web search hand-off.
- Added Settings module with language switching and a simple dark-mode toggle.
- Added explicit iPad 2 / iOS 9.3.5 / A1396 device profile.
- Added compatibility explanations for PDF, Files, Media and Cloud modules.
- Kept JavaScript ES5 and conservative CSS for older Safari.

## Run
1. Extract the ZIP.
2. Open `index.html` in Safari or serve the folder from a local/HTTPS web server.
3. On iPad, Safari's Share menu may offer **Add to Home Screen**.

## Important limitations
- This build has **not** been tested on a physical iPad 2.
- The Browser module is a launcher that hands URLs to the browser environment; it does not provide a new browser engine.
- PDF Reader, Files, Media and Cloud are informational module shells, not completed native applications.
- A web page cannot replace SpringBoard, change iOS system behavior, or freely browse the iPad filesystem.
- No jailbreak is required for this prototype. Do not attempt firmware or boot changes as part of this build.

## Compatibility approach
- No CSS Grid, `backdrop-filter`, Service Workers, modules, promises, arrow functions, or external libraries.
- Layout uses traditional CSS, floats and inline-block.
- JavaScript is ES5-style.
- Designed around the iPad 2 landscape viewport (1024×768), with a narrow-screen fallback.
