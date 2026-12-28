---
name: swiftui-craft
description: Design-minded SwiftUI craft — how to structure and write views so they look and behave like Apple's own apps. Use when writing or refactoring SwiftUI screens, choosing containers (List, Form, Grid, ScrollView, NavigationStack/SplitView, TabView, sheets, inspectors), building reusable components, tokens, previews, or making a UI adapt to Dynamic Type, Dark Mode, iPad and resizable windows. Part of the design-resources mind map.
---

# SwiftUI Craft

The goal is not "SwiftUI that compiles" — it is SwiftUI where the *system* does most of
the design work. Apple's apps look coherent because they lean on the same containers.

## 1. Pick the container before the pixels

| The screen is… | Use | Apple reference |
|---|---|---|
| A list of rows the user scans/edits | `List` (`.insetGrouped` on iOS for settings-like, `.plain` for feeds) | Mail, Reminders, Settings |
| Settings / input | `Form` with `Section` headers + footers | Settings, Wallet card details |
| A collection of visual items | `LazyVGrid` with `GridItem(.adaptive(minimum:))` | Photos, App Store, Home |
| A dashboard of mixed cards | `ScrollView` + `VStack(spacing: 12)` of cards, or `Grid` | Fitness Summary, Health, Weather |
| A detail with a hero | `ScrollView` with a full-bleed header + `.backgroundExtensionEffect()` | App Store app page, Music album |
| A 2–3 level hierarchy on iPad/Mac | `NavigationSplitView` | Notes, Mail, Files |
| 3–5 peer sections | `TabView` with `Tab(...)` | Music, Fitness, Photos, App Store |
| A focused task / creation | `.sheet` with detents | Maps place card, Reminders new item |
| Supplementary info on wide screens | `.inspector(isPresented:)` | Keynote, Freeform, Files info |

## 2. View structure rules

- **Small views.** A view body that scrolls past one screen is several views. Extract
  `struct RowView: View` — not computed `var row: some View` — so SwiftUI can diff it cheaply.
- **Data flows down, events flow up.** `@Observable` model in `@State` at the root, passed via
  `.environment(model)`; leaf views take plain values and closures.
- **Never hard-code fonts or colors in leaf views.** Use `.font(.headline)`,
  `.foregroundStyle(.secondary)`, `Color.accentColor`, or tokens from `DesignTokens.swift`.
- **Hierarchical styles beat colors:** `.foregroundStyle(.primary / .secondary / .tertiary)`
  adapts to light, dark, glass and vibrancy automatically.
- **Let containers style their content.** A `Button` in a `.toolbar` becomes glass; in a
  `List` it becomes a tinted row; in a `Form` it aligns. Don't fight it with custom styling.

## 3. The modern toolkit (iOS 26–27)

```swift
// Concentric corners: inner shapes follow the container's curvature
RoundedRectangle(cornerRadius: 20, style: .continuous)       // always .continuous
ConcentricRectangle()                                           // matches the enclosing container/device corners
    .containerShape(.rect(cornerRadius: 28))

// Items: sheets, alerts and dialogs all take optional item bindings
.sheet(item: $editing) { item in Editor(item: item) }

// Tabs
TabView {
    Tab("Summary", systemImage: "heart.text.square") { SummaryView() }
    Tab("Sharing", systemImage: "person.2") { SharingView() }
    Tab(role: .search) { SearchView() }                  // search tab sits apart, iOS 26+
}
.tabBarMinimizeBehavior(.onScrollDown)
.tabViewBottomAccessory { NowPlayingBar() }              // Music-style mini player

// Toolbars (iOS 26+; visibilityPriority/overflow are iOS 27)
.toolbar {
    ToolbarItem(placement: .topBarLeading) { Button("Close", systemImage: "xmark") { } }
    ToolbarSpacer(.flexible)
    ToolbarItemGroup { Button("Share", systemImage: "square.and.arrow.up") { } }
}

// Reordering anywhere (iOS 27): .reorderable() on ForEach + .reorderContainer(for:) on parent
// Swipe actions outside List (iOS 27): .swipeActions on a row + .swipeActionsContainer() on the ScrollView
```

Always check availability against the project's deployment target; wrap newer calls in
`if #available(iOS 27, *)`.

## 4. Adaptivity checklist (do it while building, not after)

- Dynamic Type: run the preview at `.environment(\.dynamicTypeSize, .accessibility3)`.
  Use `ViewThatFits` or switch `HStack`→`VStack` with `@Environment(\.dynamicTypeSize)`
  when `isAccessibilitySize`.
- Dark mode: preview both. No pure black text on white, no `#000` backgrounds except
  for media (Photos, TV, Camera use true black on purpose).
- Size classes / resizable iPhone windows (iOS 27): use `containerRelativeFrame`,
  `GridItem(.adaptive)`, and `ViewThatFits` — never `UIScreen.main.bounds`.
- Inactive window (iPad/Mac): read `@Environment(\.appearsActive)` and lower emphasis of
  custom accent elements when false.
- Accessibility: every icon-only button gets a text label (`Label("Share", systemImage:)`
  and `.labelStyle(.iconOnly)` — the text becomes the VoiceOver label).

## 5. Previews are a design tool

```swift
#Preview("Light") { ContentView() }
#Preview("Dark, XXL type") {
    ContentView()
        .preferredColorScheme(.dark)
        .environment(\.dynamicTypeSize, .xxxLarge)
}
```

Make at least these two previews for every screen you design.

## 6. Smells to remove on sight

- `.background(Color.white)` / `Color.black` → use `Color(.systemBackground)` or nothing.
- `.font(.system(size: 17))` → `.font(.body)`.
- `.shadow(radius: 10)` on cards → Apple cards use fill contrast, not shadows (see layout-placement).
- Custom nav bars built from `HStack` → `.toolbar` + `.navigationTitle`.
- `GeometryReader` for simple sizing → `containerRelativeFrame`, `frame(maxWidth: .infinity)`.
- Gradients on buttons, borders around everything, more than one accent color.
