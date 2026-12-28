---
name: color-combinations
description: Color combinations and palettes that look Apple-grade in SwiftUI — system & semantic colors, light/dark pairs, accent selection, 30+ studied palettes taken from Apple apps and products, data-color sets, glass-safe tints, gradients, and contrast rules. Use when choosing an app's accent, building a palette or theme, coloring charts/categories, fixing ugly or clashing colors, supporting dark mode, or tinting Liquid Glass. Part of the design-resources mind map.
---

# Color Combinations

## The Apple color model (memorise this)

A screen is built from **three layers of color**, in this proportion:

| Layer | Share of screen | Source |
|---|---|---|
| Neutrals (backgrounds, fills, labels, separators) | ~90% | semantic system colors |
| Accent (interactive things) | ~5–8% | ONE brand/app color |
| Meaning (data, status, destructive) | ~2–5% | system palette, fixed meanings |

If an accent covers more than ~10% of a screen, it's no longer an accent.

## 1. Neutrals — always semantic

```swift
Color(.systemBackground)               // base (white / black)
Color(.secondarySystemBackground)      // cards on base
Color(.systemGroupedBackground)        // base for inset grouped (light grey / black)
Color(.secondarySystemGroupedBackground) // cells/cards on grouped (white / #1C1C1E)
Color(.tertiarySystemFill)             // chips, unselected toggles, icon wells
// text
.foregroundStyle(.primary)    // label
.foregroundStyle(.secondary)  // metadata, units, captions
.foregroundStyle(.tertiary)   // placeholders, disabled
Color(.separator)             // hairlines (use sparingly)
```

**Pairing rule:** cards on `systemGroupedBackground` use `secondarySystemGroupedBackground`.
Cards on `systemBackground` use `secondarySystemBackground`. Never mix the families.

Dark mode is not inverted light mode: Apple's dark backgrounds are black (#000) base with
elevated greys (#1C1C1E, #2C2C2E, #3A3A3C). Semantic colors handle this for you.

## 2. Accent — choose one

Set it once in the asset catalog (`AccentColor`) — not `.tint` scattered everywhere.
Good accents are **mid-lightness, saturated, and recognisably one hue** so they work on both
white and black and as a glass tint.

How Apple apps pick theirs (each app = one accent):

| App | Accent | Personality |
|---|---|---|
| Mail, Files, Settings links | system blue | neutral, trustworthy |
| Notes | yellow | paper, casual |
| Music | red-pink | emotional, loud |
| Podcasts | purple | warm, spoken |
| Fitness | ring green/neon | energetic |
| Calculator, Camera states | orange / yellow | instrument |
| Health | pink | care |
| Wallet / Finance | black/neutral + card colors | serious, lets cards speak |
| Journal | soft violet | personal, quiet |
| Messages | blue + green | channel semantic |
| Home | orange (lights) / yellow | warmth |

## 3. Meaning colors — never reuse for decoration

| Meaning | Color |
|---|---|
| Destructive / error / recording / live | `.red` |
| Success / on / go / gain | `.green` |
| Warning / pending | `.orange` (yellow only on dark bg — fails contrast on white) |
| Info / link / selected | accent or `.blue` |
| Loss (finance) | `.red` |

If your accent is red or green, make destructive/success still recognisable via icon + text.

## 4. System palette (use the names, not hex)

`.red .orange .yellow .green .mint .teal .cyan .blue .indigo .purple .pink .brown .gray` —
each has tuned light/dark/increased-contrast variants. Hex values below are **reference
only** (pre-26 sRGB, light / dark); iOS 26+ slightly re-tuned several, so prefer the names.

| Name | Light | Dark |
|---|---|---|
| red | #FF3B30 | #FF453A |
| orange | #FF9500 | #FF9F0A |
| yellow | #FFCC00 | #FFD60A |
| green | #34C759 | #30D158 |
| mint | #00C7BE | #63E6E2 |
| teal | #30B0C7 | #40C8E0 |
| cyan | #32ADE6 | #64D2FF |
| blue | #007AFF | #0A84FF |
| indigo | #5856D6 | #5E5CE6 |
| purple | #AF52DE | #BF5AF2 |
| pink | #FF2D55 | #FF375F |
| brown | #A2845E | #AC8E68 |
| gray | #8E8E93 | #8E8E93 |

## 5. Custom colors: always ship a light/dark pair

```swift
extension Color {
    static let brand = Color(light: .init(red: 0.15, green: 0.39, blue: 0.92),
                             dark:  .init(red: 0.35, green: 0.56, blue: 1.00))
}
```
(`Color(light:dark:)` helper is in `templates/DesignTokens.swift`.) Dark variant: raise
lightness ~10–15%, lower saturation slightly. Better: define it in the asset catalog with
"Any / Dark / High Contrast" appearances.

## 6. Contrast rules

- Body text ≥ 4.5:1, large text (≥ 18 pt or 14 pt bold) and icons ≥ 3:1.
- White text on: blue ✅, red ✅, green ⚠️ (use dark green or bold), orange ❌, yellow ❌, mint/cyan ❌.
  → On yellow/orange/mint/cyan fills, use **black** (or `.primary` in dark) text — Calculator's
  orange keys use white glyphs at a large bold size only.
- Secondary text over images needs a scrim: `LinearGradient(colors: [.clear, .black.opacity(0.5)], …)`.
- Test with Increase Contrast and Smart Invert.

## 7. Glass & color

- Glass is neutral by default; tint it only to carry meaning (`.glassEffect(.regular.tint(.red))`
  for a recording state; `.buttonStyle(.glassProminent)` picks up the accent).
- One tinted glass element per screen at most.
- Colorful content *behind* glass is what makes glass beautiful — keep the glass itself quiet.

## 8. Gradients (the Apple way)

- Never on buttons or text in UI. Allowed for: backgrounds of hero/illustration areas,
  chart area fills (accent → clear, 30% → 0%), scrims.
- Use analogous hues only (blue→indigo, pink→orange, mint→teal). `MeshGradient` for
  ambient backgrounds (Weather/Music-style), slow animation, low saturation.
- `Color.blue.gradient` gives Apple's subtle built-in top-light gradient for fills/icons.

## 9. Studied palettes

`references/palettes.md` holds 30+ combinations studied from Apple apps, products and
marketing, each with hex values, where it comes from, and when to use it. Pick one, don't mix.
