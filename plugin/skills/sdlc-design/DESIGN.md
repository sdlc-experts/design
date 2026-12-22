# SDLC Experts design system (v1.2)

One look for every SDLC Experts site and app. The CSS lives in the `sdlc-experts/design` repo and is served at:

```
https://sdlc-experts.com/design/v1/tokens.css
https://sdlc-experts.com/design/v1/components.css
```

Live reference page with every token and component: https://sdlc-experts.com/design/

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
| `--danger` | #C4253A | Error text and icons, "fail" |
| `--ok` | #11734A | Success text, "pass". The success surface is still `--mint` |
| `--warn` | #8F5A00 | Warning text, "check this" |
| `--danger-soft` | #FFE9EC | Error surface: error notes, removed lines |
| `--ok-soft` | #DCFAEB | Success surface: added lines |
| `--sun` | #FFD45C | Marker: waiting, proposed, needs attention |
| `--rose` | #FF8FA3 | Marker: stopped, withdrawn, offline |
| `--stone` | #B9B5C6 | Marker: closed, inactive |
| `--stone-soft` | #DEDBE6 | Marker: unknown, empty |
| `--paper-deep` | #ECEBF3 | Inset areas and loading placeholders |
| `--lilac-wash` | #F6F3FF | Hover on rows and quiet buttons |
| `--hairline` | ink at 14% | Dividers inside a card (the card itself has `--line`) |
| `--scrim` | ink at 45% | Backdrop behind a dialog |

Rules:
- **Tangerine means "act".** One primary action per screen gets it. Never use it for decoration, warnings or errors.
- **Mint means "a person approved".** Don't use it as a generic accent.
- **Blue is loud.** One full blue band per page at most; text on it is white.
- Gray text goes on light surfaces only. On `--ink`, use `--ink-soft` / `--ink-dim`.
- Every body text pair must pass WCAG AA (4.5:1). Large text and UI parts 3:1.
- **Meaning colors are for text.** `--danger`, `--ok` and `--warn` pass AA (4.5:1 or better) on white, paper, lilac-wash and their own `-soft` surface. Don't put them on lilac, lilac-soft, mint or tangerine (`--danger` and `--warn` fall just under 4.5:1 on lilac-soft). Errors and warnings never use tangerine.
- **Marker colors are never text.** `--sun`, `--rose`, `--stone` and `--stone-soft` fill a `.status-dot`, a `.seg-bar` segment or a `.sticker`, always inside an ink outline and always next to a word. A status marker may also use mint (approved, done), blue (in discussion) and lilac (replaced).
- **A text link is about to act.** In a tool (`.compact`), the ink underline of a link in text and of `.link` turns tangerine on hover. That is the only other place tangerine appears.
- **A count or a selection is not an action.** `.badge` is ink, and a selected row is lilac-soft with an ink edge. Neither uses tangerine.
- Never communicate with color alone. A human gate is marked by the `✓ Human gate` label (`.gate-tag`), not only by its dark fill.

## Type

- `--display` (Bricolage Grotesque 600/800): headlines, prices, step numbers, the logo. Weight 800, tight letter-spacing (-.02em to -.035em), line-height about 1.
- `--body` (Instrument Sans 400/500/600): everything else. 18px base (17px on phones), line-height 1.6.
- `--mono`: terminal cards and code only.
- Small sizes: `--text-xs` (.8125rem: metadata, table headers, chips), `--text-sm` (.9375rem: controls, dense rows), `--text-md` (1rem), `--text-lg` (1.2rem), `--text-xl` (1.6rem). Use these instead of writing a size.
- Headlines get a max width in `ch` so they break into 2-3 lines, never one long line.

## Shape and space

- Outline: `--line` (2px solid ink) on cards, buttons, stickers, step numbers, images of people.
- Shadow: `--pop` (6px offset) on cards, `--pop-sm` (4px) on buttons and small items. No blurred shadows.
- Radius: `--radius-card` (18px) for cards, `--radius-pill` for buttons and stickers, 50% for avatars and step numbers, `--radius-sm` (10px) for small panels (callouts, popovers, toasts), `--radius-field` (12px) for inputs.
- Content width: `--wrap` (1180px); reading width: `.narrow` (760px).
- Section rhythm: `.block` 104px (72px on phones), `.section` 80px (60px).
- Buttons are at least 44px tall (56px default). Hover lifts the button 2px; active presses it in.
- `--hit` (44px) is the smallest target for anything clickable. A smaller control (a 32px `.chip`) extends its target invisibly.
- Motion: `--t-1` (120ms) for hover and press, `--t-2` (200ms) for things that enter; `--ease-out` in, `--ease-in` out. Transform and opacity only.

## Compact density (tools and apps)

A marketing page reads at 18px with 56px buttons. A tool that shows a lot at once puts `class="compact"` on `<body>`: 16px text, smaller headings with no forced line breaks, 44px buttons, and links that are not underlined unless they sit in text (`.prose`, `.callout`, `.toast`, `.link`). Everything else (colors, outlines, shadows, fonts) is the same. A header that sits on paper instead of a lilac hero adds `.ruled` to `.site-header`.

## Landing density (marketing landing pages)

The default size is for inner pages: articles, guides, a product page. A landing page that has to make its case in one scroll puts `class="landing"` on `<body>`: bigger and tighter headlines (h1 up to 6.4rem, h2 up to 3.4rem, h3 1.45rem), body line-height 1.55, roomier cards (32px padding, 24px on phones) and a 2.8rem `.price`. Colors, outlines, shadows and fonts stay the same. A tool never uses it; it uses `.compact`.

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
| `body.compact`, `.site-header.ruled` | Tool density (see above); ink rule under a header that sits on paper |
| `.btn-sm`, `.btn-ghost`, `.btn:disabled` | 44px button outside `.compact`; quiet button with no outline until hover; disabled state. An icon (`<svg>`) inside a `.btn` is spaced automatically |
| `.btn-ai` (+ `.busy`) | The AI action: lilac pill over a soft turning halo. Only for work done by AI |
| `.card.card-ai` (+ `.busy`) | A card whose content AI wrote: a flat white card over the same halo, slower and softer. `.busy` on its loading placeholder; `.skeleton` lines inside it glow and shimmer in the halo's colors. Not with `.flush` |
| `.link` | A `<button>` or `<a>` that reads as an underlined text link |
| `.sticker.sun`, `.badge`, `.kbd` | Attention label; small ink count; keyboard key hint |
| `.chip` (+ `.x`) | Removable filter chip (a `<button>`) |
| `.status-dot` + `.mint` / `.sun` / `.blue` / `.lilac` / `.rose` / `.stone` | Outlined status dot, always next to its word. Or set `style="--dot:var(--token)"` |
| `.seg-bar` | Segmented bar of counts: one child per segment, sized with `flex-grow`, filled like a dot. Needs an `aria-label` |
| `.field-label`, `.input`, `.select`, `.search` | Form label, text input, select; `.search` wraps an icon and an `.input` |
| `.card.lilac-soft`, `.card.flush` | Quiet brand card; card with no padding for a table or list that runs to its edges |
| `.card.quiet` | Something that is there but has nothing to show or do yet (empty, not set up, out of reach): paper fill, dashed outline, no pop. Never for content people came to see |
| `.card.banded` + `.card-band` (+ `.lilac`) + `.card-body` | A card that says its state in a band across the top: the lilac band (as in the site header) marks the highlighted kind; a plain band takes the card surface. The body stays white. Stickers go in the band |
| `.callout` + `.lilac-soft` / `.mint` / `.sun` / `.danger` | Inline note. Mint = waiting on or approved by a person; sun = a warning; danger = an error, with `role="alert"` |
| `.popover` | Small floating panel: menus, filters, tooltips. Position it yourself |
| `.toasts`, `.toast` (+ `.success` / `.error`), `.toast-icon`, `.toast-body` | Toast stack, bottom right, inside an `aria-live` region |
| `.table` (+ `.num`) | Data table: lilac-soft header row, hairline rows, hover wash |
| `.rows` | Outlined list (`<ul>`) with hairline dividers |
| `.empty` | Empty state: heading, one sentence, one action |
| `.sheet`, `.sheet-panel`, `.sheet-head`, `.sheet-body`, `.sheet-foot` | A `<dialog class="sheet">` that slides in from the right over a scrim. Add `.closing` while it leaves |
| `.skeleton`, `.spinner` | Loading placeholder (set its size); small spinner that takes the text color |
| `.enter-fade`, `.enter-up`, `.leave-fade` | Enter and leave motion |
| `.prose` with Markdown | `code`, `pre`, `blockquote`, `table`, `hr`, `del` and plain lists are styled inside `.prose` |
| `.prose` extras | highlight.js classes inside `pre` (code colours from tokens); `.task` (+ `.done`) for a task-list box; `.anchor`, a heading's own `#` link shown on hover or focus; `details` / `summary`; `.callout .alert-title` for GitHub alerts; `.footnotes`; `.diagram` (a framed Mermaid SVG) and `.math.display` |
| `mark`, `.mono`, `.muted`, `.small` | Search highlight; code-like text; secondary text; metadata text |
| `body.landing` | Landing density (see above) |
| `.sticker.mint` | Mint sticker, for a sticker on an `.ink` card |
| `.person` (+ `img`, `.person-body`, `.role`, `.links`) | Person card: round outlined photo, name, role, links. Use on a `.card`; it wraps under the photo on narrow screens |
| `.card.ink .price small` | The price unit on a dark card uses `--ink-soft` (it was ink on ink before v1.2) |
| `.page-hero.mint` | Mint inner-page hero, for a page about approval, finished work or a product rather than the brand |

## Accessibility (built in, keep it that way)

- Focus ring: 3px `--blue`; white on blue/ink surfaces, ink on tangerine. Never remove outlines.
- `prefers-contrast: more`: tokens switch gray to ink and soft text to white automatically.
- `prefers-reduced-motion`: no smooth scroll, no transitions.
- `forced-colors`: labels keep visible borders. Status dots and bar segments keep their fill; `.btn-ai` drops its halo and becomes a plain button; `.card-ai` becomes a plain outlined card.
- `prefers-reduced-motion` also stops the spinner, the skeleton shimmer and the AI halos, and makes enter, leave and sheet motion instant.
- `prefers-contrast: more` turns `--hairline` into full ink.
- **No gradients and no blur, with one exception:** the halo behind `.btn-ai` and `.card-ai`. It marks an action carried out by AI, or content AI wrote, and nothing else. The button and the card themselves stay flat, with an ink outline.
- Disabled buttons are 50% opaque and keep their label; say why something is disabled near it when that isn't obvious.

## Rules for every repo (and for Claude working in it)

1. **Link the two files, never copy them.** Static sites put both `<link>` tags in each page's `<head>`; Angular puts them in `src/index.html`. Add `<link rel="preconnect" href="https://sdlc-experts.com" crossorigin>` before them (sites on sdlc-experts.com itself can leave it out).
2. **No hardcoded colors or fonts.** Use `var(--token)` in all CSS, SCSS and component styles. The design-check workflow fails a pull request that adds a hex color or a font name.
3. **Use the shared classes** for anything listed above. A site's own CSS holds only its page layout.
4. **Something missing?** Don't invent it locally. Add it to `sdlc-experts/design` first, in a pull request that updates `v1/tokens.css` or `v1/components.css`, this file, and the reference page (`index.html`). Once merged, every site gets it.
5. **A marketing landing page** puts `class="landing"` on `<body>` instead of making its own heading and card sizes.
6. **Breaking changes** (renaming or removing a class or token) go in a new folder, `v2/`, never into `v1/`. Sites move to v2 on purpose, one pull request each.
7. **Tools and apps** put `class="compact"` on `<body>` and build from the app components above (`.table`, `.rows`, `.sheet`, `.callout`, fields). They don't restyle bare `nav`, `footer`, `h1` or `h2`; where one of those gets in the way, use a `<div>` or a class.
8. **Angular specifics:** component styles use `var(--…)` (CSS variables pass through view encapsulation). Global classes such as `.btn` and `.card` are used directly in templates; a wrapper component like `<app-button>` only applies them. Nothing can do SCSS math on tokens, so if a shade is needed, add it as a token. If Angular Material is used, map its theme variables to ours (for example `--mat-sys-primary: var(--blue)`).
9. **Who uses this:** `consumers.json` in the design repo lists every repo. A new site adds itself there.
