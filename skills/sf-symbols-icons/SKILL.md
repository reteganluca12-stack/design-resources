---
name: sf-symbols-icons
description: SF Symbols and iconography for Apple-style SwiftUI apps — choosing symbols, weights and scales that match text, rendering modes (monochrome, hierarchical, palette, multicolor), variants (fill, circle, slash), symbol effects and animations, icon-only buttons with labels, custom symbols, and app icon direction (layered Liquid Glass icons, dark/tinted variants). Use whenever adding icons, toolbar buttons, tab icons, settings icons, empty-state symbols, or designing an app icon. Part of the design-resources mind map.
---

# SF Symbols & Icons

## Rules

1. **Use SF Symbols first.** 6,000+ symbols that match SF Pro's weights and baselines. Browse
   them in the SF Symbols app (free from Apple). Only draw custom when no symbol exists.
2. **Icons inherit the text's font.** `Image(systemName:)` next to text should use the same
   `.font` so weight and size match automatically.
3. **Always pair with a label.** `Label("Share", systemImage: "square.and.arrow.up")` — then
   `.labelStyle(.iconOnly)` in toolbars. VoiceOver reads the title.
4. **Outline vs fill:** iOS tab bars and toolbars use the variant the system chooses; use
   `.fill` to show *selected/on* state (`.symbolVariant(isOn ? .fill : .none)`).
   Since iOS 26, toolbars prefer the plain glyph — avoid the `.circle` variants in glass bars.

## Size & weight

```swift
Image(systemName: "bell").font(.title3)                 // match a text style
Image(systemName: "bell").imageScale(.large)            // .small / .medium / .large relative to font
Image(systemName: "bell").fontWeight(.semibold)         // match bold labels
@ScaledMetric var side = 28                             // custom sizes must still scale
```
- Toolbar icons: system default (don't set a size).
- Settings icon wells: 15–17 pt semibold glyph in a 29 pt square.
- Empty states: 48–64 pt, `.secondary`.
- Onboarding feature rows: 36–44 pt, accent/colored.

## Rendering modes

| Mode | When |
|---|---|
| `.monochrome` (default) | toolbars, rows, anything in the UI chrome |
| `.hierarchical` | single color with depth — feature icons, empty states (`.symbolRenderingMode(.hierarchical)`) |
| `.palette` | 2–3 explicit colors — brand moments (`.foregroundStyle(.white, .blue)`) |
| `.multicolor` | real-world colors (weather, flags, battery) — Weather uses this |

## Effects (iOS 17–26+)

```swift
Image(systemName: "heart.fill").symbolEffect(.bounce, value: likes)        // on tap
Image(systemName: "wifi").symbolEffect(.variableColor.iterative)          // loading/searching
Image(systemName: isPlaying ? "pause.fill" : "play.fill").contentTransition(.symbolEffect(.replace))
Image(systemName: "checkmark").symbolEffect(.drawOn, isActive: done)      // iOS 26 draw-on
Image(systemName: "bell").symbolEffect(.wiggle, value: newItem)
```
One effect per interaction. Effects confirm actions — they aren't decoration.

## Common symbol choices (consistency with Apple)

| Action | Symbol |
|---|---|
| Add | `plus` |
| Close sheet | `xmark` |
| More | `ellipsis` |
| Share | `square.and.arrow.up` |
| Edit | `pencil` |
| Delete | `trash` |
| Search | `magnifyingglass` |
| Filter | `line.3.horizontal.decrease` |
| Sort | `arrow.up.arrow.down` |
| Settings | `gearshape` |
| Favorite | `heart` / `star` |
| Info | `info.circle` (in content) / `info` (in glass toolbar) |
| Done/confirm | `checkmark` |

## App icon direction (iOS 26+)

- Design in **Icon Composer** (Apple's tool): layered foreground glyph + background; the system
  adds Liquid Glass specular/refraction and produces Default, Dark, Clear and Tinted variants.
- One simple centered glyph, 2–3 layers max, bold silhouette that reads at 29 pt.
- Background: a solid color or very soft gradient from the app's accent. No text, no photos,
  no thin lines. Leave the glass effect to the system.
- Check it in the tinted (monochrome) mode — if the silhouette disappears, simplify.
