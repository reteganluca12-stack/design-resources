---
name: liquid-glass-native
description: Use Apple's Liquid Glass natively in SwiftUI — the system way, not a fake blur. Use when adding glass to toolbars, tab bars, floating buttons, custom controls, sheets or overlays; when deciding WHAT should be glass and what shouldn't; for glassEffect, GlassEffectContainer, glassEffectID morphing, glassEffectUnion, .buttonStyle(.glass/.glassProminent), backgroundExtensionEffect, scrollEdgeEffectStyle, tab bar accessories; or when migrating materials/blur to glass. Part of the design-resources mind map.
---

# Liquid Glass, natively

Liquid Glass is a **material for the navigation layer**. It refracts what is behind it,
reacts to touch, and morphs between shapes. It only looks right when (a) the system draws
it and (b) there is real content underneath to refract.

## The one decision that matters: what is glass?

| Glass ✅ | Not glass ❌ |
|---|---|
| Toolbars, nav bar buttons, tab bar | List rows, cards of content, text blocks |
| Floating action buttons / clusters | Full-screen backgrounds |
| Sheets at partial detents (automatic) | Images, video, charts |
| Mini-player / bottom accessory | Every container "to look modern" |
| Map controls, camera controls, media scrubbers | Glass on glass (stacking) |

Rule of thumb from Apple's own apps: **a screen has 1–3 glass groups, all at the edges**
(top toolbar, bottom bar/tab bar, maybe one floating control). The middle is content.

## Step 1 — get glass for free

Compile with the latest SDK and use standard components. These become glass with zero code:
`NavigationStack` toolbars, `TabView`, `.searchable`, `.sheet` (partial detents),
`.popover`, `Menu`, `.toolbar` buttons, `Slider`/`Toggle` knobs, `NavigationSplitView` sidebars.

Then **delete** what fights it:
- `.toolbarBackground(...)`, `.presentationBackground(...)` on sheets,
- custom `UIBlurEffect` / `.ultraThinMaterial` behind bars,
- solid-color nav bars, hairline dividers under bars.

## Step 2 — custom glass, correctly

```swift
// A single control
Button { } label: { Image(systemName: "location.fill").frame(width: 44, height: 44) }
    .glassEffect(.regular.interactive(), in: .circle)

// Buttons: prefer the system styles over hand-rolled glass
Button("Add to Library") { }.buttonStyle(.glassProminent)   // primary, tinted with accent
Button("Share", systemImage: "square.and.arrow.up") { }.buttonStyle(.glass)

// Tint = meaning, not decoration
.glassEffect(.regular.tint(.orange).interactive())          // e.g. an active/recording state
```

Variants: `.regular` (default, adaptive legibility), `.clear` (only over bold media —
needs a dimming layer for legible text), `.identity` (no glass, useful for conditional/
accessibility toggles).

## Step 3 — group, morph, union

Glass cannot sample glass. Neighbouring glass shapes **must** share a container so they
blend and morph like Maps' controls.

```swift
@Namespace private var glass
@State private var expanded = false

GlassEffectContainer(spacing: 12) {
    HStack(spacing: 12) {
        if expanded {
            ForEach(tools) { tool in
                Button(tool.name, systemImage: tool.symbol) { }
                    .labelStyle(.iconOnly)
                    .frame(width: 48, height: 48)
                    .glassEffect(.regular.interactive(), in: .circle)
                    .glassEffectID(tool.id, in: glass)
            }
        }
        Button(expanded ? "Close" : "Tools", systemImage: expanded ? "xmark" : "pencil.tip") {
            withAnimation(.bouncy) { expanded.toggle() }
        }
        .labelStyle(.iconOnly)
        .frame(width: 48, height: 48)
        .glassEffect(.regular.interactive(), in: .circle)
        .glassEffectID("toggle", in: glass)
    }
}
```

- `spacing:` on the container = the distance at which shapes start to melt together.
- `.glassEffectUnion(id:namespace:)` makes separate views render as **one** glass shape
  (e.g. zoom +/– in Maps).
- `.glassEffectTransition(.matchedGeometry)` (default) vs `.materialize` for appear/disappear.

## Step 4 — make content flow under the glass

```swift
Image(item.hero).resizable().scaledToFill()
    .backgroundExtensionEffect()        // mirrors+blurs the image under the sidebar/toolbar

ScrollView { ... }
    .scrollEdgeEffectStyle(.soft, for: .top)   // .hard on Mac-like dense UIs
```

Let scroll content go edge-to-edge (`.ignoresSafeArea` for hero media only); the system
adds the scroll-edge effect so titles stay legible.

## Tab bar & bottom accessory (Music / Podcasts pattern)

```swift
TabView {
    Tab("Home", systemImage: "house") { Home() }
    Tab("Library", systemImage: "square.stack") { Library() }
    Tab(role: .search) { Search() }
}
.tabBarMinimizeBehavior(.onScrollDown)
.tabViewBottomAccessory { MiniPlayer() }   // glass capsule above the tab bar
```

## Toolbars (iOS 26/27)

- Group related actions with `ToolbarItemGroup`; separate groups with `ToolbarSpacer(.fixed)`.
- Push to the trailing edge with `ToolbarSpacer(.flexible)`.
- Use `.sharedBackgroundVisibility(.hidden)` on an item to pull it out of the shared glass pill.
- iOS 27: `.visibilityPriority(.high)` keeps a group visible when space is tight;
  `ToolbarOverflowMenu` decides what goes into "…"; `.topBarPinnedTrailing` pins an item.
- Icons, not words, in toolbars (the text goes in the `Label` for accessibility).
  The exception is a single confirm action: "Done" / "Save" with `.buttonStyle(.glassProminent)`.

## Accessibility (non-negotiable)

The system adapts glass automatically to **Reduce Transparency**, **Increase Contrast**,
**Reduce Motion**, and the iOS 27 **Liquid Glass transparency slider** — *only* if you use
the system APIs. Faked glass (blur + white stroke) does not adapt: don't build it.

Test every glass screen with Reduce Transparency ON and in Dark Mode over a white photo
and a black photo.

## Pitfalls

- Glass over a flat solid background looks like a grey pill — glass needs content behind it.
- `.rotationEffect` on glass distorts the shape; rotate the content inside instead.
- Hit area = content, not glass: add `.contentShape(.circle)` / `.rect` to the label.
- Many separate `.glassEffect`s = many offscreen passes; group them in one container.
- Don't put `.glassEffect` on a view that is already inside a toolbar — it's already glass.
- Text on `.clear` glass over bright media needs a dark gradient scrim underneath.

## Fallback for older targets

```swift
extension View {
    @ViewBuilder func glassOrMaterial(in shape: some Shape = Capsule()) -> some View {
        if #available(iOS 26, macOS 26, *) { self.glassEffect(.regular, in: shape) }
        else { self.background(.regularMaterial, in: shape) }
    }
}
```

See also `${CLAUDE_PLUGIN_ROOT}/templates/GlassComponents.swift`.
