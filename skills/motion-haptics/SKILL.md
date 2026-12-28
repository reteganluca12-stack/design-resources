---
name: motion-haptics
description: Motion, animation and haptics for Apple-style SwiftUI — spring presets, which animation to use for what, transitions, matched geometry / zoom navigation transitions, numeric and symbol content transitions, scroll-driven effects, phase/keyframe animations, Reduce Motion, and sensoryFeedback haptics. Use when adding animation, making UI feel alive or "Apple smooth", animating state changes, transitions between screens, or adding haptic feedback. Part of the design-resources mind map.
---

# Motion & Haptics

## Principles (from Apple's apps)

1. **Springs, not curves.** Apple motion is physical: it starts fast and settles. Use springs.
2. **Motion explains change.** Animate *where something came from / went to* (zoom from a
   thumbnail, glass morphing). Never animate just to decorate.
3. **Fast.** UI responses 0.2–0.35 s. Anything over 0.5 s must be a deliberate moment.
4. **Interruptible.** Springs + gestures can be grabbed mid-flight; never block input.
5. **Respect Reduce Motion.** Replace movement with cross-fades.

## Presets

| Use | Animation |
|---|---|
| Default state change | `.smooth` (no bounce) |
| Toggling, expanding, glass morph | `.snappy` or `.bouncy` (playful) |
| Things appearing with personality | `.spring(duration: 0.4, bounce: 0.25)` |
| Large layout change / sheets | system (don't override) |
| Opacity only | `.easeInOut(duration: 0.2)` |

```swift
withAnimation(.snappy) { isExpanded.toggle() }
.animation(.smooth, value: selection)   // scoped to a value — always pass `value:`
```

## Transitions

```swift
// Navigation zoom (Photos/App Store feel), iOS 18+
NavigationLink(value: item) { Thumb(item).matchedTransitionSource(id: item.id, in: ns) }
.navigationDestination(for: Item.self) { Detail($0).navigationTransition(.zoom(sourceID: $0.id, in: ns)) }

// Insert/remove
.transition(.blurReplace)            // modern default for swapping content
.transition(.move(edge: .bottom).combined(with: .opacity))

// Numbers & symbols
Text(total, format: .number).contentTransition(.numericText(value: total))
Image(systemName: icon).contentTransition(.symbolEffect(.replace))
```

## Scroll-driven

```swift
.scrollTransition { content, phase in
    content.opacity(phase.isIdentity ? 1 : 0.6).scaleEffect(phase.isIdentity ? 1 : 0.95)
}
.onScrollGeometryChange(for: Bool.self) { $0.contentOffset.y > 120 } action: { _, collapsed in showCompactTitle = collapsed }
```
Keep scroll effects subtle (≤ 5% scale, ≥ 0.6 opacity).

## Ambient & sequences

- `PhaseAnimator` for looping attention (a pulsing record dot).
- `KeyframeAnimator` for a single crafted moment (a success checkmark).
- `MeshGradient` points animated over 6–12 s for atmospheric backgrounds.

## Haptics — `sensoryFeedback`

```swift
.sensoryFeedback(.success, trigger: savedCount)      // task completed
.sensoryFeedback(.selection, trigger: pickerValue)   // stepping through values
.sensoryFeedback(.impact(weight: .light), trigger: toggled)
.sensoryFeedback(.warning, trigger: validationFailed)
.sensoryFeedback(.increase / .decrease, trigger: value)
```
Haptics accompany *meaningful* results — completion, snapping, errors. Not every tap.

## Reduce Motion

```swift
@Environment(\.accessibilityReduceMotion) private var reduceMotion
withAnimation(reduceMotion ? .none : .bouncy) { … }
.transition(reduceMotion ? .opacity : .scale.combined(with: .opacity))
```
