// DesignTokens.swift — from the design-resources plugin.
// Copy into your app target and adjust the accent. Everything else should stay semantic.

import SwiftUI

// MARK: - Spacing (4-pt scale)

enum Space {
    static let xxs: CGFloat = 2
    static let xs: CGFloat = 4
    static let s: CGFloat = 8
    static let m: CGFloat = 12
    static let l: CGFloat = 16   // screen margin, card padding
    static let xl: CGFloat = 20
    static let xxl: CGFloat = 32 // between sections
    static let xxxl: CGFloat = 48
}

// MARK: - Corner radii (always use .continuous)

enum Radius {
    static let iconWell: CGFloat = 7
    static let thumbnail: CGFloat = 10
    static let card: CGFloat = 20
    static let hero: CGFloat = 28

    /// Inner radius that stays concentric with an outer radius at a given padding.
    static func concentric(outer: CGFloat, padding: CGFloat) -> CGFloat { max(outer - padding, 0) }
}

// MARK: - Color

extension Color {
    /// A light/dark pair without an asset catalog entry.
    init(light: Color, dark: Color) {
        #if canImport(UIKit)
        self.init(uiColor: UIColor { $0.userInterfaceStyle == .dark ? UIColor(dark) : UIColor(light) })
        #else
        self.init(nsColor: NSColor(name: nil) { appearance in
            appearance.bestMatch(from: [.darkAqua, .aqua]) == .darkAqua ? NSColor(dark) : NSColor(light)
        })
        #endif
    }

    // Neutrals — semantic, adapt to dark mode, Increase Contrast and glass.
    #if canImport(UIKit)
    static let canvas = Color(uiColor: .systemGroupedBackground)
    static let surface = Color(uiColor: .secondarySystemGroupedBackground)
    static let well = Color(uiColor: .tertiarySystemFill)
    #else
    static let canvas = Color(nsColor: .windowBackgroundColor)
    static let surface = Color(nsColor: .controlBackgroundColor)
    static let well = Color(nsColor: .quaternaryLabelColor)
    #endif

    /// The one accent. Prefer setting AccentColor in the asset catalog and using Color.accentColor.
    static let brand = Color(light: Color(red: 0.00, green: 0.48, blue: 1.00),
                             dark: Color(red: 0.04, green: 0.52, blue: 1.00))
}

/// Semantic data colors — one fixed color per kind of data (see color-combinations).
enum DataColor {
    static let positive = Color.green
    static let negative = Color.red
    static let warning = Color.orange
    static let neutral = Color.gray

    /// Ordered series: one hue at decreasing strength.
    static func ramp(_ base: Color = .accentColor, steps: Int = 4) -> [Color] {
        guard steps > 1 else { return [base] }
        return (0..<steps).map { base.opacity(1 - Double($0) * 0.75 / Double(steps - 1)) }
    }
}

// MARK: - Type

extension Font {
    static let hero = Font.system(.largeTitle, design: .default, weight: .bold)
    static let heroNumber = Font.system(.largeTitle, design: .rounded, weight: .bold)
    static let posterNumber = Font.system(size: 96, weight: .thin) // Weather-style, only for giant numbers
    static let sectionTitle = Font.title3.weight(.semibold)
    static let tinyCaps = Font.caption2.weight(.semibold)
}

extension View {
    /// Small uppercase label (App Store stats, Weather module headers).
    func tinyCapsStyle() -> some View {
        font(.tinyCaps).textCase(.uppercase).tracking(0.5).foregroundStyle(.secondary)
    }
}

// MARK: - Card

struct Card<Content: View>: View {
    var padding: CGFloat = Space.l
    @ViewBuilder var content: Content

    var body: some View {
        content
            .padding(padding)
            .frame(maxWidth: .infinity, alignment: .leading)
            .background(Color.surface, in: .rect(cornerRadius: Radius.card, style: .continuous))
    }
}

/// Health-style card header: tinted icon + label, neutral body.
struct CardHeader: View {
    let title: String
    let systemImage: String
    var tint: Color = .accentColor

    var body: some View {
        Label(title, systemImage: systemImage)
            .font(.subheadline.weight(.semibold))
            .foregroundStyle(tint)
    }
}

#Preview {
    ScrollView {
        VStack(spacing: Space.m) {
            Card {
                VStack(alignment: .leading, spacing: Space.s) {
                    CardHeader(title: "Steps", systemImage: "figure.walk", tint: .orange)
                    HStack(alignment: .firstTextBaseline, spacing: Space.xs) {
                        Text(8_412, format: .number).font(.heroNumber).monospacedDigit()
                        Text("steps").font(.subheadline.weight(.semibold)).foregroundStyle(.secondary)
                    }
                }
            }
            Card {
                Text("Highlights").tinyCapsStyle()
                Text("You walked more this week than last week.").font(.body)
            }
        }
        .padding(Space.l)
    }
    .background(Color.canvas)
}
