---
name: sdlc-design
description: The SDLC Experts design system. Use before creating or changing any UI, CSS, SCSS, HTML template or Angular component in an SDLC Experts repo, and when asked to review a page's design, colors, fonts or layout.
---

# SDLC Experts design system

Read `DESIGN.md` (next to this file) before any UI work. It is the single source of truth for colors, type, shape, components and accessibility.

Then, in every change:

1. The repo must link the shared CSS (`https://sdlc-experts.github.io/design/v1/tokens.css` and `components.css`), never copy it. If it doesn't, add the links first.
2. Use `var(--token)` for every color, font, outline, shadow and radius. Never write a hex color, `rgb()`, or a font name in the repo's own CSS, SCSS or component styles.
3. Build from the shared classes in DESIGN.md before writing new CSS. A repo's own CSS holds only page layout.
4. If what you need doesn't exist in the design system (a new token, component, variant or rule), don't add it locally. Open a pull request in `sdlc-experts/design` that adds it to `v1/tokens.css` or `v1/components.css`, documents it in `plugin/skills/sdlc-design/DESIGN.md`, shows it on the reference page (`index.html`), and bumps `version` in `plugin/.claude-plugin/plugin.json`. Use it in your repo once that's merged.
5. Never rename or remove anything in `v1/`. Breaking changes go in `v2/`.
6. Before finishing, check contrast for any new text/background pair (AA 4.5:1 for body text) and look at the page at 375px and 1280px wide.
