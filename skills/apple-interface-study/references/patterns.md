# The 25 recurring patterns (with SwiftUI)

Each pattern was seen in 3+ Apple apps (see `system-apps.md`). Tokens like `Space.m`
come from `templates/DesignTokens.swift`.

### 1. One hero per screen
Weather temp, Fitness rings, Stocks price. The hero is 3–6× the body size.
```swift
VStack(spacing: 4) {
    Text("Bucharest").font(.title2.weight(.medium))
    Text("21°").font(.system(size: 96, weight: .thin))
    Text("Mostly Sunny").font(.title3.weight(.medium))
    Text("H:24°  L:13°").font(.title3.weight(.medium))
}
.foregroundStyle(.white)
```

### 2. Glass edges, content center
Toolbar on top, tab bar / bottom bar / input capsule at the bottom, content scrolls underneath. See liquid-glass-native.

### 3. Semantic data colors
A fixed color per *kind of data*, reused in charts, labels, icons, widgets.
```swift
enum Metric { case move, exercise, stand
    var color: Color { switch self { case .move: .pink; case .exercise: .green; case .stand: .cyan } } }
```

### 4. One accent + neutrals
UI controls in the accent; everything else label/secondaryLabel/fills. Calculator: grey, light grey, orange.

### 5. Three-level row hierarchy (Mail)
```swift
VStack(alignment: .leading, spacing: 2) {
    HStack(alignment: .firstTextBaseline) {
        Text(sender).font(.headline)
        Spacer()
        Text(date, style: .date).font(.subheadline).foregroundStyle(.secondary)
    }
    Text(subject).font(.subheadline)
    Text(preview).font(.subheadline).foregroundStyle(.secondary).lineLimit(2)
}
```

### 6. Settings row with icon square
```swift
LabeledContent {
    Text("On").foregroundStyle(.secondary)
} label: {
    Label {
        Text("Wi-Fi")
    } icon: {
        Image(systemName: "wifi").font(.system(size: 15, weight: .semibold))
            .foregroundStyle(.white)
            .frame(width: 29, height: 29)
            .background(.blue, in: .rect(cornerRadius: 7, style: .continuous))
    }
}
```

### 7. Rounded, monospaced numerals for live numbers
```swift
Text(value, format: .number).font(.system(.largeTitle, design: .rounded, weight: .bold)).monospacedDigit()
    .contentTransition(.numericText())
```

### 8. Filled = on
```swift
Image(systemName: "airplane").symbolVariant(isOn ? .fill : .none)
    .foregroundStyle(isOn ? .white : .primary)
    .background(isOn ? Color.orange : Color(.tertiarySystemFill), in: .circle)
```

### 9. Monochrome text over dynamic backgrounds
Over photos/skies use white + `.secondary` opacity only, and a subtle scrim if needed.

### 10. Stats strip (App Store)
```swift
ScrollView(.horizontal) {
    HStack(spacing: 0) {
        ForEach(stats) { s in
            VStack(spacing: 4) {
                Text(s.label).font(.caption2.weight(.semibold)).textCase(.uppercase).foregroundStyle(.secondary)
                Text(s.value).font(.title2.bold()).foregroundStyle(.secondary)
                Text(s.caption).font(.caption).foregroundStyle(.secondary)
            }
            .frame(width: 110)
            if s.id != stats.last?.id { Divider().frame(height: 36) }
        }
    }
}.scrollIndicators(.hidden)
```

### 11. Tile grid with counts (Reminders, Passwords)
```swift
LazyVGrid(columns: [GridItem(.flexible(), spacing: 12), GridItem(.flexible())], spacing: 12) {
    ForEach(tiles) { t in
        VStack(alignment: .leading, spacing: 10) {
            HStack {
                Image(systemName: t.symbol).font(.title3).foregroundStyle(.white)
                    .frame(width: 34, height: 34).background(t.color, in: .circle)
                Spacer()
                Text("\(t.count)").font(.system(.title, design: .rounded, weight: .bold))
            }
            Text(t.title).font(.headline).foregroundStyle(.secondary)
        }
        .padding(12)
        .background(Color(.secondarySystemGroupedBackground), in: .rect(cornerRadius: 12, style: .continuous))
    }
}
```

### 12. Tinted header, neutral body (Health)
Category name colored + semibold small; value in primary.

### 13. Collapsing header → compact toolbar
Large title / big icon scroll away and reappear small in the toolbar (`.navigationTitle` + `.toolbarTitleDisplayMode(.inlineLarge)` or `onScrollGeometryChange` to show a toolbar item).

### 14. Module card (Weather)
Small caps header with icon in secondary, big value, one-line explanation.

### 15. Footers that explain consequences
`Section { … } footer: { Text("Turning this off will …") }` — Apple puts the *why* under the control.

### 16. Metadata row
`Text("2025 · PG-13 · Sci-Fi · 2 hr 6 min")` in `.subheadline` secondary. Middot with spaces.

### 17. Detented sheet as primary UI (Maps, Find My)
```swift
.sheet(isPresented: .constant(true)) {
    PlaceList().presentationDetents([.height(120), .medium, .large])
        .presentationBackgroundInteraction(.enabled(upThrough: .medium))
        .interactiveDismissDisabled()
}
```

### 18. Tight gutters for media, loose for structure
Photo grid 1–2 pt; between sections 24–32 pt.

### 19. One big center action
Camera shutter, Voice Memos record, Journal "+". ~64–78 pt circle, bottom center, in the thumb zone.

### 20. Friendly empty state
`ContentUnavailableView` — symbol, title, one sentence, one action.

### 21. Modal navigation contract
Cancel leading (plain), title centered, confirm trailing (bold/prominent). Disable confirm until valid.
```swift
.toolbar {
    ToolbarItem(placement: .cancellationAction) { Button("Cancel", role: .cancel) { dismiss() } }
    ToolbarItem(placement: .confirmationAction) { Button("Add") { save() }.disabled(!isValid) }
}
```

### 22. What's New onboarding
Big two-line centered title; 3 feature rows (40 pt colored symbol, headline, secondary sentence); full-width prominent button pinned bottom; secondary text link under it.

### 23. One widget, one question
"How much is left?", "What's next?" — a widget answers exactly one.

### 24. One-idea section (apple.com)
Headline 48+ pt bold tight tracking, one-line subhead in secondary, giant visual, one link. 100+ pt vertical space between sections.

### 25. Selection by accent stroke + checkmark
```swift
.overlay { RoundedRectangle(cornerRadius: 14, style: .continuous)
    .strokeBorder(isSelected ? Color.accentColor : Color(.separator), lineWidth: isSelected ? 2 : 1) }
```
