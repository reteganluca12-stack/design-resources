---
name: typography
description: Text sizes, weights, and type hierarchy for Apple platforms in SwiftUI — the full Dynamic Type scale for iOS/macOS/watchOS, which style to use where, weight pairing, SF Pro vs Rounded vs Serif vs Mono, tracking, line limits, numbers, and custom fonts that scale. Use when choosing font sizes, building a type scale, fixing weak hierarchy, making text accessible, or styling titles, numbers and labels. Part of the design-resources mind map.
---

# Typography

## The iOS type scale (Dynamic Type, default "Large")

| Style | SwiftUI | Size / Leading (pt) | Default weight | Use for |
|---|---|---|---|---|
| Large Title | `.largeTitle` | 34 / 41 | Regular (nav: Bold) | Screen title, hero numbers in cards |
| Title 1 | `.title` | 28 / 34 | Regular | Section heroes, sheet titles, onboarding titles (bold) |
| Title 2 | `.title2` | 22 / 28 | Regular | Card titles, big secondary headings |
| Title 3 | `.title3` | 20 / 25 | Regular | Subsection titles, emphasized values |
| Headline | `.headline` | 17 / 22 | **Semibold** | Row titles, emphasis inside body |
| Body | `.body` | 17 / 22 | Regular | Default reading text, list rows |
| Callout | `.callout` | 16 / 21 | Regular | Explanatory text in callouts/cards |
| Subheadline | `.subheadline` | 15 / 20 | Regular | Secondary row lines, metadata, values |
| Footnote | `.footnote` | 13 / 18 | Regular | Section footers, fine print |
| Caption 1 | `.caption` | 12 / 16 | Regular | Labels under icons, chart labels |
| Caption 2 | `.caption2` | 11 / 13 | Regular | Smallest — timestamps in tight spaces, axis ticks |

Never go below 11 pt on iOS. macOS body is 13 pt (styles map automatically).
watchOS body is ~16 pt with large titles ~34 pt rounded.

Tracking is applied automatically per size by SF Pro (positive at large sizes is handled by
SF Display optical sizing). **Don't add tracking** except: uppercase small labels (`.tracking(0.5)`)
and marketing-style giant headlines (slight negative, e.g. `-0.5` at 48+ pt).

## The hierarchy recipe (most screens need only this)

```
Hero      .largeTitle.bold() or .title.bold()        (1 per screen)
Heading   .headline   or .title3.weight(.semibold)
Body      .body                                       primary
Meta      .subheadline / .footnote                    .secondary
```

Change **weight and color before size**. Two sizes + two weights + two greys covers 90% of UIs.

## Weight pairing

| Pair | Effect | Seen in |
|---|---|---|
| Bold title + Regular body | standard, crisp | Everywhere (iOS 26 titles are heavier) |
| Semibold headline + Regular secondary | list rows | Mail, Messages |
| **Thin/Light giant number** + Medium labels | elegant poster | Weather, Clock, Lock Screen |
| Heavy/Black rounded numbers + Semibold unit | sporty, playful | Fitness, Activity |
| Medium everything (no bold) | soft, calm | Journal, Weather labels |

Rules: avoid Ultralight/Thin below 40 pt. Avoid Black in body. Max 3 weights per screen.

## Font designs

```swift
.font(.system(.title, design: .default))    // SF Pro — UI default
.font(.system(.title, design: .rounded))    // SF Pro Rounded — numbers, health/fitness, kids, friendly
.font(.system(.title, design: .serif))      // New York — reading, editorial, journaling, Books/News
.font(.system(.body, design: .monospaced))  // SF Mono — code, IDs, tabular
.fontWidth(.condensed / .expanded)          // SF Compressed/Expanded — dense data / display moments
```
Pick ONE personality design (Rounded *or* Serif) in addition to default. Not both.

## Numbers

```swift
Text(price, format: .currency(code: "EUR")).monospacedDigit()   // no jitter when updating
Text(count, format: .number).contentTransition(.numericText())   // rolling digits
// Units smaller and secondary (Text `+` is deprecated since iOS 26 — use a baseline HStack)
HStack(alignment: .firstTextBaseline, spacing: 4) {
    Text("7").font(.largeTitle.bold())
    Text("hr").font(.title3.weight(.semibold)).foregroundStyle(.secondary)
}
```

## Line length, alignment, limits

- Readable line: 50–75 characters. On iPad/Mac, constrain: `.frame(maxWidth: 680)`.
- Align leading for anything read; center only heroes, onboarding, empty states, buttons.
- `lineLimit(2)` previews; `.truncationMode(.tail)`; `.minimumScaleFactor(0.8)` only on single-line heroes.
- Paragraph spacing: `.lineSpacing(2)` for long body text only.

## Dynamic Type — required

- Use text styles, never `.system(size:)` for UI text.
- Custom sizes must scale: `@ScaledMetric(relativeTo: .body) var iconSize = 24`.
- Custom fonts: `.font(.custom("Inter", size: 17, relativeTo: .body))`.
- At accessibility sizes, horizontal layouts switch to vertical (`ViewThatFits` or `dynamicTypeSize.isAccessibilitySize`).
- Fixed-size exceptions (no scaling): giant decorative heroes (cap with `.dynamicTypeSize(...DynamicTypeSize.xxxLarge)`), tab bar labels (system handles).

## Case & punctuation

- Title Case for buttons, nav titles, tab names; Sentence case for descriptions, footers, alerts body.
- Uppercase only for tiny labels (caption2, semibold, tracking 0.5) — App Store stats, Weather module headers.
- Use real characters: … (ellipsis), “ ” quotes, – en dash for ranges, · middot for metadata.

## Custom font guidance

If the brand needs a custom font, use it only for display (titles, heroes) and keep SF for UI
text and numbers. Good pairs with SF: New York (serif), Instrument Serif, Fraunces (display),
Inter (if you must replace SF — but you rarely should on Apple platforms).
