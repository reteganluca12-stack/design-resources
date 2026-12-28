---
name: design-review
description: Final design review for Apple-platform SwiftUI screens — a scored checklist covering hierarchy, color, typography, layout, Liquid Glass usage, symbols, motion, accessibility and Apple-likeness, with fixes. Use after building or changing any UI, when asked "does this look good / Apple-like?", "review my design", or before shipping a screen. Also use on screenshots. Part of the design-resources mind map.
---

# Design Review

Run this after every UI change. If there's a simulator or preview available, *look* at the
screen (screenshot it in light and dark) — don't review from code alone.

## Score each area 0–2 (0 = broken, 1 = OK, 2 = Apple-grade)

### 1. Hierarchy
- [ ] Exactly one hero; the eye lands on it within a second.
- [ ] Exactly one primary action, visibly the strongest control.
- [ ] Secondary info is secondary color/weight, not just smaller.

### 2. Color (color-combinations)
- [ ] ≥ 90% neutral semantic colors.
- [ ] One accent, only on interactive elements.
- [ ] Meaning colors used only for meaning.
- [ ] Contrast ≥ 4.5:1 body, 3:1 large/icons; no white text on yellow/orange/mint.
- [ ] Works in dark mode (checked, not assumed).

### 3. Typography (typography)
- [ ] Only text styles (no fixed `size:` for UI text).
- [ ] ≤ 3 weights, ≤ 4 sizes on screen.
- [ ] Numbers that change use `.monospacedDigit()`.
- [ ] Survives `accessibility3` Dynamic Type without clipping.

### 4. Layout (layout-placement)
- [ ] All spacing from the 4-pt scale; group gap ≥ 2× item gap.
- [ ] One leading edge; values aligned trailing.
- [ ] Touch targets ≥ 44 pt; primary action in thumb zone.
- [ ] Continuous, concentric corners; no borders around cards; no decorative shadows.

### 5. Liquid Glass (liquid-glass-native)
- [ ] Glass only on the navigation/control layer, at edges.
- [ ] Nearby glass grouped in `GlassEffectContainer`.
- [ ] No faked glass (blur + stroke), no glass on glass, no `.toolbarBackground` leftovers.
- [ ] Content scrolls under bars; hero uses `backgroundExtensionEffect` if beside a sidebar.
- [ ] Checked with Reduce Transparency.

### 6. Symbols (sf-symbols-icons)
- [ ] SF Symbols matched to text font; icon-only buttons have labels.
- [ ] Fill variant = selected/on state only.

### 7. Motion (motion-haptics)
- [ ] State changes animate with springs; scoped `value:`.
- [ ] Haptics only on meaningful results.
- [ ] Reduce Motion fallback.

### 8. Apple-likeness (apple-interface-study)
- [ ] Name the closest Apple screen. Does this screen feel like it belongs next to it?
- [ ] Standard components used wherever they exist.
- [ ] At most ONE bespoke "signature" element.

## For websites (score these instead of 5 and 6)

### 5w. Web structure (web-interface-study)
- [ ] The headline is 4–9 words; the subhead is one sentence that says what it is.
- [ ] At most 2 CTAs above the fold, repeated at the end; social proof right after the hero.
- [ ] Text ≤ 65ch; section padding 96–160 desktop and 64–96 mobile; no horizontal scroll at 375 px.

### 6w. Web craft (web-craft)
- [ ] All values come from tokens; light and dark both checked; focus rings visible.
- [ ] ≤ 2 font families (+ mono), hero font preloaded, images sized and lazy-loaded.
- [ ] Reduced motion respected.

Look at the page in the browser at 375 px and 1280 px before scoring.

## For logos and icons

Use the test table in `logo-design` (Step 7) and the checklist in `icon-design` (section 8).
Score the logo out of 25 (simplicity, distinctiveness, relevance, scalability, versatility, 1–5 each).
Never score a mark you haven't rendered at 16 px and 1024 px.

## Output format

```
Score: 13/16  (Hierarchy 2 · Color 1 · Type 2 · Layout 1 · Glass 2 · Symbols 2 · Motion 1 · Apple 2)
Closest Apple reference: Fitness → Summary
Top fixes (highest impact first):
1. …  (file:line, the concrete change)
2. …
3. …
```
Then apply the fixes if the user is building (not just asking for critique), and re-score.

Anything below 12/16 isn't done.
