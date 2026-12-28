---
name: web-craft
description: Build Apple-grade and Stripe/Linear-grade websites in HTML/CSS, Tailwind, React or Next.js. Covers design tokens (type scale, spacing, color, radius, shadow) in CSS variables, fluid type with clamp(), layout grids and containers, light/dark themes, components (nav, hero, buttons, cards, bento, pricing, footer), responsive rules, motion, accessibility and performance. Ships a working starter page. Use when building or restyling any website, landing page, portfolio, web app UI or HTML artifact. Part of the design-resources mind map.
---

# Web Craft

Workflow: pick an archetype and reference sites (`web-interface-study`), then pick type and
color (`brand-identity-study`, `color-combinations`), then start from
`references/tokens.css` + `references/starter.html`, then review (`design-review`, web section).

## 1. Tokens first (CSS variables)

Copy `references/tokens.css`. Never hard-code a value that has a token. The token set:

- **Type scale (fluid):** `--text-xs … --text-display` using `clamp()`, so headings shrink on
  mobile with no breakpoints. Ratio ≈ 1.25 for body sizes and ≈ 1.333 for display.
- **Spacing:** a 4 px base (`--space-1` = 4 px … `--space-32` = 128 px). Section padding is `--section`
  (`clamp(64px, 10vw, 160px)`).
- **Color:** semantic roles, never named hues: `--bg`, `--surface`, `--surface-2`, `--text`,
  `--text-2`, `--text-3`, `--border`, `--accent`, `--accent-contrast`, `--focus`.
  Dark mode redefines the same roles.
- **Radius:** `--radius-s` 6, `--radius-m` 12, `--radius-l` 20, `--radius-pill` 999.
- **Shadow:** at most two levels, soft and layered. On dark backgrounds, use borders instead.

## 2. Typography on the web

```css
body { font: 400 var(--text-base)/1.6 var(--font-sans); -webkit-font-smoothing: antialiased; text-rendering: optimizeLegibility; }
h1, .display { font-weight: 600; letter-spacing: -0.035em; line-height: 1.05; text-wrap: balance; }
h2 { letter-spacing: -0.025em; line-height: 1.1; text-wrap: balance; }
p  { text-wrap: pretty; max-width: 65ch; }
.num { font-variant-numeric: tabular-nums; }
.eyebrow { font: 500 var(--text-xs)/1 var(--font-mono); text-transform: uppercase; letter-spacing: .08em; color: var(--accent); }
```
- Large type needs **negative tracking** (−2% to −4%). Small uppercase labels need **positive** tracking (+6% to +10%).
- **Free fonts that match the leaders:** Inter / Inter Display, Geist, Instrument Serif, Fraunces,
  Newsreader, IBM Plex, Manrope, Space Grotesk, DM Sans, Figtree, JetBrains Mono, Commit Mono,
  EB Garamond. The full mapping from proprietary brand fonts to free ones is in `brand-identity-study`.
- Load fonts with `font-display: swap`, preload the hero weight only, and prefer one variable file.
  On Apple devices, `font-family: -apple-system, "SF Pro Text", system-ui` gives SF for free.

## 3. Layout

```css
.container { width: min(100% - 2*var(--gutter), 1200px); margin-inline: auto; }
.narrow    { width: min(100% - 2*var(--gutter), 720px);  margin-inline: auto; }
.grid-12   { display: grid; grid-template-columns: repeat(12, 1fr); gap: var(--space-6); }
.auto-grid { display: grid; grid-template-columns: repeat(auto-fit, minmax(min(280px, 100%), 1fr)); gap: var(--space-4); }
.bento     { display: grid; grid-template-columns: repeat(4, 1fr); grid-auto-rows: 220px; gap: var(--space-4); }
section    { padding-block: var(--section); }
```
- Gutter: 16 px mobile, 24 px tablet, 32 px desktop (`--gutter: clamp(16px, 4vw, 32px)`).
- Breakpoints: mobile-first, with `min-width` at 640 / 960 / 1280. Prefer `clamp()` and
  `auto-fit` grids over many media queries. Container queries help with components.
- Vertical rhythm: inside a group gap ≤ 16, between groups 32–48, between sections 96–160.

## 4. Components (recipes in `starter.html`)

| Component | Spec |
|---|---|
| Nav | 64 px tall, sticky, `backdrop-filter: saturate(180%) blur(20px)` over a translucent `--bg`, 1 px bottom border once scrolled. Logo left, 4–6 links center or left, 1–2 CTAs right. |
| Primary button | 44–48 px tall, pill or `--radius-m`, `--accent` fill, 15–16 px weight 500, padding 0 20 px. Hover: brightness 1.08 and translateY(−1 px). |
| Secondary button | Same size, transparent with a 1 px `--border`, or plain text with an arrow → |
| Card | `--surface`, 1 px `--border`, `--radius-l`, padding 24–32. Hover lifts 2 px only if clickable. |
| Badge / pill | 24–28 px tall, 12–13 px text, `--surface-2` fill, 1 px border. |
| Input | 44 px, `--radius-m`, 1 px border; focus is a 3 px `--focus` ring with offset. |
| Code window | `--surface-2`, three 10 px dots, mono 14 px / 1.7. |

## 5. Light / dark

```css
:root { color-scheme: light dark; }
@media (prefers-color-scheme: dark) { :root:not([data-theme="light"]) { /* dark roles */ } }
:root[data-theme="dark"] { /* dark roles */ }
```
Dark is not inverted: use warm or cool near-black (#0b0b0c, #111214, #141413), surfaces +4% and +8%
lighter, borders at 8–12% white, and the accent lifted 10% in lightness.

## 6. Motion

- Reveal on scroll: opacity 0 → 1 and translateY 12 px → 0 over 600 ms with `cubic-bezier(.2,.7,.2,1)`,
  staggered 60 ms. Use IntersectionObserver or CSS `animation-timeline: view()`.
- Hover: 150–200 ms. Never animate layout properties. Use transform and opacity only.
- `@media (prefers-reduced-motion: reduce)` disables it all.

## 7. Accessibility and performance (non-negotiable)

- Contrast ≥ 4.5:1 body and 3:1 large text. Visible `:focus-visible` rings (learn from GOV.UK).
- Semantic HTML: `header nav main section footer`, one `h1`, buttons are `<button>`, links are `<a>`.
- Images: `width`/`height` set, `loading="lazy"` below the fold, AVIF/WebP, `alt` text.
- Aim for LCP < 2.5 s: a preloaded hero font, no layout shift, at most 2 font files.

## 8. Tailwind / React mapping

Put the tokens into Tailwind v4's `@theme { --color-accent: …; --font-sans: … }` (or v3's
`theme.extend`) and use the semantic names (`bg-surface text-text-2`), never raw palette
classes like `bg-gray-100` scattered in markup. In React, components take variants
(`<Button variant="primary" size="lg">`), not style props.

## 9. Web smells

- Centered body paragraphs, or more than 75 characters per line.
- More than 2 font families (plus mono). More than one accent.
- Gradient buttons, glows on everything, drop shadows on dark backgrounds.
- Stock photos of people pointing at laptops. Use product UI, illustrations, or real photography.
- Seven CTAs above the fold, or carousels for important content.
- Pure #000 text on pure #fff for a premium brand. Use #141413 / #1d1d1f on #fafafa / #faf9f5.
