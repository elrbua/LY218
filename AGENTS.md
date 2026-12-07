# AGENTS.md — LY218 contributor instructions

## Mission

Maintain LY218 as a lightweight, touch-first web home interface for iPad 2 (A1396) on iOS 9.3.5. This is an application-layer project, not an iOS replacement or system modification.

## Mandatory compatibility baseline

- Target legacy Safari/WebKit on iOS 9.3.5.
- Use ES5 JavaScript: `var`, function declarations/expressions, ordinary callbacks.
- Avoid arrow functions, classes, modules, async/await, template literals, optional chaining, nullish coalescing, and other post-ES5 syntax.
- Use conservative CSS supported by old WebKit. Do not use CSS Grid, `backdrop-filter`, custom properties, or modern selectors/APIs without verified iOS 9 support.
- Do not depend on Service Workers, installable PWA features, or modern browser storage APIs.
- Prefer local, lightweight assets and graceful fallbacks.
- Keep tap targets comfortably sized and avoid hover-only interactions.
- Support Arabic RTL and English LTR. Set direction explicitly when switching language.

## Architecture and scope

- Keep the project as a browser-hosted interface unless the owner explicitly approves a different architecture.
- The Browser module is a link/search launcher. Do not claim it embeds a new browser engine.
- PDF, Files, Media, and Cloud screens must be labeled as prototypes until their functionality is implemented and verified.
- Do not attempt to replace SpringBoard, alter the lock screen, modify firmware, or change boot behavior.
- Do not add jailbreak, exploit, or system-patching instructions to the project without a separate explicit request and safety review.
- Never bypass DRM, licensing, authentication, or access controls.

## Implementation practices

1. Inspect the existing files and understand the current structure before editing.
2. Make the smallest coherent change that solves the task.
3. Preserve existing behavior unless the task explicitly changes it.
4. Avoid large frameworks and unnecessary dependencies.
5. Use semantic HTML where practical, accessible labels, visible focus states, and touch-friendly controls.
6. Handle missing features and errors visibly; never make placeholder controls appear functional.
7. Keep strings organized so Arabic and English can be maintained consistently.
8. Use relative paths for project assets.
9. Do not introduce secrets, tokens, personal data, or machine-specific paths.
10. Update README and CHANGELOG when behavior, setup, compatibility, or limitations change.

## Verification

- Check JavaScript syntax for ES5 compatibility.
- Search for unsupported CSS properties and modern browser APIs before finalizing.
- Test layout at 1024×768 and a portrait viewport.
- Test RTL and LTR, navigation, touch targets, and keyboard fallback.
- If physical iPad testing is unavailable, state that clearly. Do not claim hardware verification based only on desktop testing.

## Git discipline

- Do not force-push or rewrite history.
- Do not delete user files or overwrite existing work without inspecting it first.
- Use focused commit messages.
- Summarize changed files, verification performed, and remaining risks in the final report.
