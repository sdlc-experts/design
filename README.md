# SDLC Experts design system

One look for every SDLC Experts site and app, kept in one place.

- **Live reference:** https://sdlc-experts.com/design/
- **Rules (for people and for Claude):** [`plugin/skills/sdlc-design/DESIGN.md`](plugin/skills/sdlc-design/DESIGN.md)

## What's here

| Path | What it is |
|---|---|
| `v1/tokens.css` | Colors, fonts, outlines, shadows, radii. The only place they are defined |
| `v1/components.css` | Base styles and shared components (buttons, cards, steps, flow, terminal...), plus the building blocks for tools and apps (compact density, fields, table, sheet, callouts...) |
| `v1/fonts/`, `v1/logo-mark.svg` | Self-hosted fonts and the logo mark |
| `index.html` | Live reference page that renders every token and component |
| `plugin/` | Claude Code plugin `sdlc-design`: the skill + DESIGN.md every repo's Claude reads |
| `.claude-plugin/marketplace.json` | Makes this repo a plugin marketplace called `sdlc-experts` |
| `.github/workflows/design-check.yml` | Shared pull-request check: no hardcoded colors or fonts |
| `consumers.json` | Every repo that uses this design system |
| `infra/` | Hosting on AWS: S3 + CloudFront (stack `sdlc-design`), served at sdlc-experts.com/design/ through the site's distribution. Every push to `main` publishes (`.github/workflows/deploy.yml`) |

## Connect a repo

1. **CSS**, in every page's `<head>` (Angular: `src/index.html`):
   ```html
   <link rel="preconnect" href="https://sdlc-experts.com" crossorigin>
   <link rel="stylesheet" href="https://sdlc-experts.com/design/v1/tokens.css">
   <link rel="stylesheet" href="https://sdlc-experts.com/design/v1/components.css">
   ```
2. **Claude**, in `.claude/settings.json`:
   ```json
   {
     "extraKnownMarketplaces": {
       "sdlc-experts": { "source": { "source": "github", "repo": "sdlc-experts/design" }, "autoUpdate": true }
     },
     "enabledPlugins": { "sdlc-design@sdlc-experts": true }
   }
   ```
3. **Pull-request check**, in `.github/workflows/design.yml`:
   ```yaml
   name: Design
   on: pull_request
   jobs:
     design:
       uses: sdlc-experts/design/.github/workflows/design-check.yml@main
   ```
4. Add the repo to `consumers.json` here.

## Changing the design

Change it here, never in a site. Update `v1/`, DESIGN.md and the reference page in one pull request, and bump `version` in `plugin/.claude-plugin/plugin.json` when the rules change. Breaking changes (renaming or removing anything) go in `v2/`.
