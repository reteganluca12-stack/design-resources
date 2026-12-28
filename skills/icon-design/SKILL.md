---
name: icon-design
description: Design original icons and icon sets as SVG: UI icon systems (a 24 px grid, keylines, stroke weight, caps/joins, optical balance, consistency rules like SF Symbols, Lucide and Phosphor), filled vs outline states, app icons (iOS/macOS squircle, Icon Composer layers, Android adaptive), favicons, and illustrated feature icons, with rendering checks at real sizes. Use when the user needs custom icons, an icon set, an app icon, a favicon, or icons that match a brand; for standard UI icons in SwiftUI prefer SF Symbols (see sf-symbols-icons). Part of the design-resources mind map.
---

# Icon Design

First ask: **does an existing system already have it?** SF Symbols (Apple platforms), Lucide,
Phosphor or Heroicons (web), Material Symbols (Android). Custom icons are for brand moments, missing
concepts, or a whole custom set. Never mix two icon styles on one screen.

Render everything with `${CLAUDE_PLUGIN_ROOT}/tools/render.swift icon.svg sheet.png 16 24 32 48 96`
and look at the sheet. Icons are judged at their real size.

## 1. The UI icon grid (24 × 24)

```
viewBox 0 0 24 24
live area:  2 px padding → 20 × 20
keylines:   circle Ø20 · square 18×18 · portrait 16×20 · landscape 20×16
stroke:     1.5 (refined, Lucide/SF-regular feel) or 2 (bold, friendly)
caps/joins: round + round (friendly) or butt + miter (technical) — pick one for the whole set
corners:    outer radius 2, inner radius 1 (or square everywhere)
```
- Snap points to the 0.5 grid for odd stroke widths and to the integer grid for even ones, so lines
  render crisp on 1× screens.
- Different shapes need different sizes to *look* the same size: a circle uses the Ø20 keyline,
  a square the 18 keyline, and a triangle overshoots.
- Visual weight: dense icons (a grid of dots) need a thinner feel or fewer details. Open icons can use more.

## 2. Consistency rules for a set

| Property | Keep identical across the set |
|---|---|
| Stroke width | always (never scale an icon to "fit") |
| Cap & join | always |
| Corner radius | per size class |
| Perspective | flat, front view (no 3/4 views unless the whole set is 3D) |
| Detail level | 2–4 elements per icon max |
| Metaphors | one per concept, reused (the same "document" shape everywhere) |
| Angles | 0°, 45°, 90° (plus 30°/60° if needed), no random angles |

Draw the set's **base shapes first** (document, folder, person, circle frame, square frame) and build
the icons from them. That's how SF Symbols and Lucide stay coherent.

## 3. Templates

```svg
<!-- Outline UI icon, 1.5 stroke, round -->
<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="none" stroke="currentColor"
     stroke-width="1.5" stroke-linecap="round" stroke-linejoin="round">
  <rect x="3" y="4" width="18" height="16" rx="3"/>
  <path d="M3 9h18M8 2.5v3M16 2.5v3"/>
</svg>
```
- Use `currentColor` so icons inherit text color (web), or export as a template image / custom SF
  Symbol for Xcode.
- **Filled variant** = the *selected/on* state: fill the main shape and cut the details out in the
  background color, or use evenodd.
- **Duotone** (Phosphor-style): main stroke at 100% + one fill shape at 20% opacity.

## 4. Custom SF Symbols (Apple apps)

To make custom icons behave like SF Symbols (weights, scales, text alignment):
export an SF Symbols template from the SF Symbols app (File → Export Template), draw on the Regular-M
row following its margins, and import back. Or keep the 24-grid SVG and add it to the asset catalog
as a "Symbol Image". Keep the stroke matched to SF Regular (~1.6 px at 17 pt).

## 5. App icons

| Platform | Canvas | Shape | Notes |
|---|---|---|---|
| iOS / iPadOS 26+ | 1024 × 1024 | the system masks a squircle | Icon Composer: foreground layers (SVG) + background; the system adds Liquid Glass and generates Default / Dark / Clear / Tinted |
| macOS 26+ | 1024 | the same squircle family as iOS (unified) | no more free-form shapes; the system mask applies |
| watchOS | 1024 | circle | keep the glyph inside the center 80% |
| Android | 108 dp adaptive | any mask | the safe zone is the center 66 dp; separate foreground/background layers |
| Web favicon | SVG + 32 px PNG + 180 px apple-touch | square | the SVG favicon can include `@media (prefers-color-scheme: dark)` |

Design rules (from studying Apple's own and top App Store icons):
- **One glyph, centered, filling about 55–62% of the width.** No text, no screenshots, no photos.
- Bold silhouette, 2–3 layers max (for glass depth), a solid or very soft gradient background
  (the same hue, ±8% lightness top→bottom).
- Make it distinctive at 29 px in a grid of other icons. Check the tinted (monochrome) mode too.
- Use the brand mark if it's simple. Otherwise use a single object metaphor (Notes = paper, Camera = lens).

```svg
<!-- 1024 app icon preview (squircle mask only for previewing; ship the full square to Xcode) -->
<svg viewBox="0 0 1024 1024" xmlns="http://www.w3.org/2000/svg">
  <defs><linearGradient id="bg" x1="0" y1="0" x2="0" y2="1"><stop offset="0" stop-color="#4C74FF"/><stop offset="1" stop-color="#2447E0"/></linearGradient></defs>
  <path fill="url(#bg)" d="…paste output of: python3 ${CLAUDE_PLUGIN_ROOT}/tools/squircle.py 1024 5…"/>
  <!-- glyph here, ~600 px wide, optical center nudged up ~12 px -->
</svg>
```

## 6. Favicon

- Simplify the mark: drop the wordmark and fine details, and thicken strokes for 16 px.
- SVG favicon with dark-mode support:
```svg
<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 32 32">
  <style>path{fill:#141413}@media (prefers-color-scheme:dark){path{fill:#faf9f5}}</style>
  <path d="…"/>
</svg>
```
`<link rel="icon" href="/favicon.svg" type="image/svg+xml">` + `<link rel="icon" href="/favicon-32.png" sizes="32x32">` + `<link rel="apple-touch-icon" href="/apple-touch-icon.png">`.

## 7. Illustrated feature icons (onboarding, marketing)

48–96 px, more detail allowed: 2–3 brand colors, one light source (top-left), a soft inner
gradient, and shapes from the same primitive family as the logo. Keep them flat or isometric,
never both in one set.

## 8. Review checklist

- [ ] Renders crisp at 16/24/32 (no half-pixel blur on key lines).
- [ ] Same stroke, caps, corners and detail level across the set.
- [ ] Recognisable without its label? If not, the metaphor is wrong; pick a more common one.
- [ ] Filled and outline states are both drawn when the icon toggles.
- [ ] App icon: one glyph, readable at 29 px, OK in tinted mode.
