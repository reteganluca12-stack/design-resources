---
name: design-resources
description: The root of the Design Resources mind map. Use FIRST whenever designing, building, restyling or reviewing any UI or visual identity — Apple-platform apps in SwiftUI (iOS, iPadOS, macOS, watchOS, visionOS), websites and landing pages (HTML/CSS, Tailwind, React), logos, icons, app icons, favicons, brand fonts and colors. Covers "make this look like Apple/Stripe/Linear made it", "make it minimal/premium/prettier", choosing colors, fonts, spacing or layout, and Liquid Glass. Routes to the branch skills.
---

# Design Resources — the mind map

```
                                   ┌─ swiftui-craft ........ how to write the views
          ┌─ BUILD (Apple) ────────┼─ liquid-glass-native .. the navigation layer, natively
          │                        └─ sf-symbols-icons ..... system icons, weights
          │
          ├─ BUILD (Web) ──────────── web-craft ............. tokens, layout, components, starter page
          │
DESIGN ───┼─ LOOK ─────────────────┬─ color-combinations ... palettes that work
RESOURCES │                        ├─ typography ........... sizes, weights, hierarchy
          │                        └─ layout-placement ..... grid, spacing, where things go
          │
          ├─ MAKE (Identity) ──────┬─ logo-design .......... original marks in SVG, tested by rendering
          │                        └─ icon-design .......... icon sets, app icons, favicons
          │
          ├─ LEARN ────────────────┬─ apple-interface-study . 49 Apple screens, dissected
          │                        ├─ web-interface-study ... 75+ websites, real fonts/colors
          │                        └─ brand-identity-study .. 60+ brands: logos, type, color
          │
          ├─ FEEL ─────────────────── motion-haptics ........ springs, transitions, haptics
          │
          └─ CHECK ────────────────── design-review ......... the final pass before shipping
```

## Which path?

| Task | Path |
|---|---|
| iOS/Mac app screen | apple-interface-study → layout → typography → color → swiftui-craft + liquid-glass-native → design-review |
| Website / landing page | web-interface-study → brand-identity-study (fonts) → color → web-craft → design-review |
| Logo / brand | brand-identity-study → logo-design → icon-design (app icon, favicon) → color |
| Icon set | icon-design (+ sf-symbols-icons first on Apple platforms) |

## How to use the map

1. **Find the closest reference first** (for websites, use `web-interface-study`; for brands,
   `brand-identity-study`). Before inventing anything, open
   `apple-interface-study` and pick the 1–3 Apple apps whose job is closest to the
   screen being built (a list of things → Reminders/Mail; a dashboard → Fitness/Weather/Health;
   a media detail → Music/TV/App Store). Borrow their structure, not their pixels.
2. **Decide the skeleton** with `layout-placement` (navigation model, where the primary
   action lives, margins, grid).
3. **Set type** with `typography` (one hero, one body, one quiet secondary — that's usually all).
4. **Pick color** with `color-combinations` (neutral canvas + ONE accent is the Apple default).
5. **Build it** with `swiftui-craft`, putting chrome on `liquid-glass-native`, icons from
   `sf-symbols-icons`, and movement from `motion-haptics`.
6. **Always finish with `design-review`.** Never call a screen done without it.

Load only the branches the task needs — a color question needs `color-combinations`, not all ten.

## The five laws (apply to every branch)

1. **Content is the interface.** Chrome floats above it and gets out of the way. Glass is for
   controls; content is never glass.
2. **One thing is loudest.** Every screen has exactly one hero (a number, an image, a title)
   and one primary action. Everything else steps down in size, weight, or color.
3. **Use the system before inventing.** System fonts, semantic colors, SF Symbols, standard
   containers (`List`, `Form`, `NavigationStack`, `TabView`, `.sheet`, `.toolbar`) give you
   Dynamic Type, Dark Mode, accessibility and Liquid Glass for free.
4. **Hierarchy through restraint.** Prefer changing *weight* and *secondary color* over
   adding sizes, colors, borders, or shadows. Remove before you add.
5. **Consistent rhythm.** Spacing from a 4-pt scale, corner radii that are concentric,
   alignment to a single leading edge.

## Shared assets in this plugin

- `${CLAUDE_PLUGIN_ROOT}/templates/DesignTokens.swift` — spacing, radii, type and palette tokens.
- `${CLAUDE_PLUGIN_ROOT}/templates/GlassComponents.swift` — ready glass controls (floating
  tool cluster, joined stepper, bottom primary action).
- `${CLAUDE_PLUGIN_ROOT}/skills/web-craft/references/tokens.css` + `starter.html` — web tokens and a
  complete, responsive, light/dark landing page.
- `${CLAUDE_PLUGIN_ROOT}/tools/render.swift` (SVG → PNG / contact sheet), `wordmark.swift` (text →
  SVG outlines), `squircle.py` (Apple-style superellipse path). All have zero dependencies on macOS.
- `${CLAUDE_PLUGIN_ROOT}/examples/stride/` — a full worked logo + app icon + icon set, including
  the mistakes the render tests caught.

Copy them into the user's project (don't reference the plugin path from app code) and adapt.

## Platform target

Default to the latest SDK (iOS 27 / macOS 27, Swift 6). Liquid Glass shipped in the 26
releases and is automatic in 27 (the compatibility opt-out is gone). If the project targets
older OS versions, gate glass APIs with `if #available(iOS 26, *)` and fall back to materials.
