---
name: layout-placement
description: Layout, spacing and placement for Apple-style SwiftUI screens — where things go (primary actions, navigation, titles, controls), margins, the 4/8-pt spacing scale, card and list geometry, concentric corner radii, touch targets, thumb zones, grids, iPad/Mac/resizable layouts, and visual rhythm. Use when arranging a screen, deciding where a button or control should live, fixing cramped or floaty spacing, choosing corner radii, or adapting a layout to other sizes. Part of the design-resources mind map.
---

# Layout & Placement

## 1. Where things go (iPhone)

```
┌──────────────────────────────┐
│ ◀ Back      Title      ⋯  ＋ │  ← top glass: navigation + secondary actions (icons)
│ Large Title                  │  ← screen identity (scrolls into the bar)
│                              │
│   CONTENT (owns the center,  │  ← hero first, then supporting info,
│   scrolls under the glass)   │     most important → least, top → bottom
│                              │
│                       ( ＋ ) │  ← one floating primary action (optional), bottom-trailing
│ ┌──────────────────────────┐ │
│ │ ⌂  ♫  ◎  ⚲               │ │  ← bottom glass: tab bar / toolbar / input — thumb zone
└──────────────────────────────┘
```

- **Primary action:** bottom (thumb zone) — prominent button, floating glass button, or
  center bottom for "the one thing" apps (Camera, Journal). In modals: top-trailing "Done/Add".
- **Navigation:** back top-leading; tabs at the bottom (≤5); search as its own tab (iOS 26+)
  or in the bottom toolbar.
- **Secondary actions:** top-trailing icons, or a `Menu` (`ellipsis`) when >2.
- **Destructive:** far from primary, at the bottom of a form/sheet, red, with confirmation.
- **Filters / scope:** segmented control under the title or in the toolbar, not floating mid-content.
- **Status / context:** top of content, small (`.footnote` secondary).

## 2. Spacing scale (4-pt base)

| Token | pt | Use |
|---|---|---|
| `xxs` | 2 | between title and subtitle lines in a row |
| `xs` | 4 | icon ↔ label tight, stacked numbers + units |
| `s` | 8 | inside compact groups, chip padding |
| `m` | 12 | between cards, inside small cards |
| `l` | 16 | **screen margin**, card padding, row padding |
| `xl` | 20 | standard margin on larger iPhones / card padding for heroes |
| `xxl` | 24–32 | between sections |
| `xxxl` | 40–64 | hero breathing room, onboarding |

Rule of proximity: space *inside* a group < space *between* groups (at least 2×).
E.g. row lines 2–4 pt, rows 12 pt, sections 32 pt.

## 3. Margins & widths

- iPhone screen margin: 16 pt (20 pt on Pro Max / for airy designs). Use system margins
  (`List`, `Form`, `.scenePadding()`, `.contentMargins`) instead of hard-coding where possible.
- Readable width on iPad/Mac: `.frame(maxWidth: 680)` for text; centered.
- Full-bleed only for media heroes, maps, and photo grids.

## 4. Geometry

- **Touch targets ≥ 44×44 pt** (iOS), 28 pt on macOS. Small icon? Pad it: `.frame(minWidth: 44, minHeight: 44).contentShape(.rect)`.
- **Corner radii (continuous style always):**

| Element | Radius |
|---|---|
| Small chips/tags | capsule |
| Buttons | capsule (iOS 26+ default) |
| Icon wells (29 pt Settings) | 7 |
| List thumbnails 44–60 pt | 8–10 |
| Cards | 16–22 (inset grouped lists ≈ 26 on iOS 26) |
| Sheets / large panels | system |
| Widgets | `ContainerRelativeShape()` |

- **Concentric corners:** inner radius = outer radius − padding. A card of radius 24 with 12 pt
  padding holds an image of radius 12. Or use `ConcentricRectangle()` / `.containerShape`.
- Hairline separators: only in lists; inset to the text's leading edge (system does this).

## 5. Alignment

- One leading edge per screen. Text, icons and cards all align to the margin.
- Align values on a trailing column (Settings, stats tables).
- Baselines: `HStack(alignment: .firstTextBaseline)` when mixing sizes (number + unit, title + date).
- Center alignment only for: heroes, onboarding, empty states, single buttons, poster layouts.

## 6. Grids

```swift
// Adaptive tile grid — works on iPhone, iPad, resizable windows
LazyVGrid(columns: [GridItem(.adaptive(minimum: 160), spacing: 12)], spacing: 12) { … }
// Dashboard: one full-width card, then 2-up squares (Fitness/Weather)
// Media: 3 columns iPhone portrait, 1–2 pt spacing (Photos)
// Carousels: .scrollTargetBehavior(.viewAligned) + .containerRelativeFrame(.horizontal, count: 2, spacing: 12)
//   plus .contentMargins(.horizontal, 16) so the next card peeks
```

## 7. Cards

- Card = `secondarySystemGroupedBackground` fill on `systemGroupedBackground`, radius 16–22,
  padding 16. No border. No shadow (shadows only for "physical" floating objects).
- Card header: small icon + label in secondary or category color; content below.
- Don't nest cards in cards. Use spacing and type inside.

## 8. Adaptive placement

| Width | Navigation | Layout |
|---|---|---|
| iPhone compact | `TabView` / `NavigationStack` | 1 column, cards 2-up |
| iPhone resized narrow (iOS 27) | same | `ViewThatFits`, adaptive grids |
| iPad / Mac | `NavigationSplitView`, TabView becomes sidebar (`.tabViewStyle(.sidebarAdaptable)`) | 2–3 columns, inspector |
| visionOS | ornaments, glass windows | spatial depth, bigger targets (60 pt) |

## 9. Rhythm checklist

- [ ] Every spacing value is from the scale.
- [ ] Group spacing ≥ 2× item spacing.
- [ ] One leading edge.
- [ ] Primary action in the thumb zone, ≥ 44 pt, visibly the strongest.
- [ ] Corners continuous and concentric.
- [ ] Nothing important hidden under glass at rest (respect safe areas for controls; let only scrolling content pass under).
