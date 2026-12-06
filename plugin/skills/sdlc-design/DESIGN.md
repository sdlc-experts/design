# SDLC Experts design system (v1)

One look for every SDLC Experts site and app. The CSS lives in the `sdlc-experts/design` repo and is served at:

```
https://sdlc-experts.github.io/design/v1/tokens.css
https://sdlc-experts.github.io/design/v1/components.css
```

Live reference page with every token and component: https://sdlc-experts.github.io/design/

## The look in one paragraph

Flat, bold and friendly. Light paper background, flat brand colors with no gradients, a thick ink outline (2px) on every card and button, and a hard offset "pop" shadow instead of soft blur. Big, tight Bricolage Grotesque headlines; Instrument Sans for everything else. Pill-shaped buttons and stickers. Plenty of space. Every color has one job.

## Color roles (never swap them)

| Token | Hex | Job |
|---|---|---|
| `--ink` | #17151F | Text, outlines, shadows, dark "gate" cards, footer |
| `--paper` | #F2F3F7 | Page background |
| `--white` | #FFFFFF | Cards and light surfaces |
| `--muted` | #4A4658 | Secondary text on light surfaces (5.1:1 or better on every light surface) |
| `--ink-soft` | #D7D4E3 | Body text on `--ink` (never pure white body text on dark) |
| `--ink-dim` | #9D98B0 | Secondary text on `--ink` |
| `--ink-line` | #3A3647 | Dividers on `--ink` |
| `--lilac` | #C9B8FF | Brand surface: header, hero, a highlighted card |
| `--lilac-soft` | #E6DEFF | Quiet brand surface: add-ons, side panels |
| `--blue` | #3355FF | At most one statement section per page, and the focus ring |
| `--mint` | #9EF0C8 | Human approval, success, "done". Gates and checkmarks only |
| `--tangerine` | #FF6B3D | The action. Primary CTA button and the booking section only. Text on it is `--ink` |

Rules:
- **Tangerine means "act".** One primary action per screen gets it. Never use it for decoration, warnings or errors.
- **Mint means "a person approved".** Don't use it as a generic accent.
- **Blue is loud.** One full blue band per page at most; text on it is white.
- Gray text goes on light surfaces only. On `--ink`, use `--ink-soft` / `--ink-dim`.
- Every body text pair must pass WCAG AA (4.5:1). Large text and UI parts 3:1.
- Never communicate with color alone. A human gate is marked by the `✓ Human gate` label (`.gate-tag`), not only by its dark fill.

## Type

- `--display` (Bricolage Grotesque 600/800): headlines, prices, step numbers, the logo. Weight 800, tight letter-spacing (-.02em to -.035em), line-height about 1.
- `--body` (Instrument Sans 400/500/600): everything else. 18px base (17px on phones), line-height 1.6.
- `--mono`: terminal cards and code only.
- Headlines get a max width in `ch` so they break into 2-3 lines, never one long line.

## Shape and space

- Outline: `--line` (2px solid ink) on cards, buttons, stickers, step numbers, images of people.
- Shadow: `--pop` (6px offset) on cards, `--pop-sm` (4px) on buttons and small items. No blurred shadows.
- Radius: `--radius-card` (18px) for cards, `--radius-pill` for buttons and stickers, 50% for avatars and step numbers.
- Content width: `--wrap` (1180px); reading width: `.narrow` (760px).
- Section rhythm: `.block` 104px (72px on phones), `.section` 80px (60px).
- Buttons are at least 44px tall (56px default). Hover lifts the button 2px; active presses it in.

## Components (in components.css)

| Class | Use |
|---|---|
| `.btn`, `.btn-cta`, `.btn-light`, `.btn-blue` | Buttons. `.btn-cta` = the one primary action |
| `.sticker` | Small pill label above a card title |
| `.card` + `.lilac` / `.mint` / `.tangerine` / `.ink` | Cards; text color follows the surface automatically |
| `.price` | Large price with a `<small>` unit |
| `.grid2`, `.grid3`, `ul.list` | Layout and lists |
| `.block` + `.block-lilac` / `-blue` / `-mint` / `-tangerine` / `-paper`, `.head`, `.intro` | Full-width color bands on landing pages |
| `.page-hero`, `.section`, `.prose`, `.cta` | Inner pages |
| `.site-header`, `.logo`, `nav`, `footer` | Header and footer |
| `.steps` + `li.gate` + `.gate-tag` | Numbered steps; dark steps with a tag are human approval gates |
| `.flow` (`.num`, `.who`, `.what`, `.sync`, `li.gate`) | The request-to-PR flow: cards joined by hand-drawn arrows |
| `.card.term` (`.term-bar`, `.term-body`, `.term-out`) | Terminal-style card |
| `.faq` | One FAQ item |
| `.video-frame` | Outlined 16:9 video |
| `.skip`, `.sr-only` | Accessibility helpers |

## Accessibility (built in, keep it that way)

- Focus ring: 3px `--blue`; white on blue/ink surfaces, ink on tangerine. Never remove outlines.
- `prefers-contrast: more`: tokens switch gray to ink and soft text to white automatically.
- `prefers-reduced-motion`: no smooth scroll, no transitions.
- `forced-colors`: labels keep visible borders.

## Rules for every repo (and for Claude working in it)

1. **Link the two files, never copy them.** Static sites put both `<link>` tags in each page's `<head>`; Angular puts them in `src/index.html`. Add `<link rel="preconnect" href="https://sdlc-experts.github.io" crossorigin>` before them.
2. **No hardcoded colors or fonts.** Use `var(--token)` in all CSS, SCSS and component styles. The design-check workflow fails a pull request that adds a hex color or a font name.
3. **Use the shared classes** for anything listed above. A site's own CSS holds only its page layout.
4. **Something missing?** Don't invent it locally. Add it to `sdlc-experts/design` first, in a pull request that updates `v1/tokens.css` or `v1/components.css`, this file, and the reference page (`index.html`). Once merged, every site gets it.
5. **Breaking changes** (renaming or removing a class or token) go in a new folder, `v2/`, never into `v1/`. Sites move to v2 on purpose, one pull request each.
6. **Angular specifics:** component styles use `var(--…)` (CSS variables pass through view encapsulation). Global classes such as `.btn` and `.card` are used directly in templates; a wrapper component like `<app-button>` only applies them. Nothing can do SCSS math on tokens, so if a shade is needed, add it as a token. If Angular Material is used, map its theme variables to ours (for example `--mat-sys-primary: var(--blue)`).
7. **Who uses this:** `consumers.json` in the design repo lists every repo. A new site adds itself there.
