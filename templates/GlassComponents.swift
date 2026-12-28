// GlassComponents.swift — from the design-resources plugin.
// Native Liquid Glass building blocks (iOS 26+ / macOS 26+). Copy into your app target.

import SwiftUI

// MARK: - Floating tool cluster (Freeform / Maps style), morphs open and closed

struct GlassTool: Identifiable, Hashable {
    let id: String
    let title: String
    let systemImage: String
}

@available(iOS 26, macOS 26, *)
struct FloatingToolCluster: View {
    let tools: [GlassTool]
    var onSelect: (GlassTool) -> Void = { _ in }

    @Namespace private var glass
    @State private var expanded = false

    var body: some View {
        GlassEffectContainer(spacing: 12) {
            HStack(spacing: 12) {
                if expanded {
                    ForEach(tools) { tool in
                        Button(tool.title, systemImage: tool.systemImage) { onSelect(tool) }
                            .labelStyle(.iconOnly)
                            .frame(width: 48, height: 48)
                            .contentShape(.circle)
                            .glassEffect(.regular.interactive(), in: .circle)
                            .glassEffectID(tool.id, in: glass)
                    }
                }
                Button(expanded ? "Close" : "Tools", systemImage: expanded ? "xmark" : "pencil.tip") {
                    withAnimation(.bouncy) { expanded.toggle() }
                }
                .labelStyle(.iconOnly)
                .contentTransition(.symbolEffect(.replace))
                .frame(width: 48, height: 48)
                .contentShape(.circle)
                .glassEffect(.regular.interactive(), in: .circle)
                .glassEffectID("toggle", in: glass)
            }
        }
        .sensoryFeedback(.impact(weight: .light), trigger: expanded)
    }
}

// MARK: - Joined control pair (Maps zoom +/−): two buttons rendered as one glass shape

@available(iOS 26, macOS 26, *)
struct GlassStepper: View {
    @Binding var value: Int
    @Namespace private var glass

    var body: some View {
        GlassEffectContainer {
            VStack(spacing: 0) {
                Button("Increase", systemImage: "plus") { value += 1 }
                    .frame(width: 44, height: 44)
                    .glassEffect(.regular.interactive())
                    .glassEffectUnion(id: "stepper", namespace: glass)
                Button("Decrease", systemImage: "minus") { value -= 1 }
                    .frame(width: 44, height: 44)
                    .glassEffect(.regular.interactive())
                    .glassEffectUnion(id: "stepper", namespace: glass)
            }
            .labelStyle(.iconOnly)
        }
        .sensoryFeedback(.selection, trigger: value)
    }
}

// MARK: - Bottom primary action (thumb zone) for onboarding / paywalls / forms

@available(iOS 26, macOS 26, *)
struct BottomPrimaryAction: View {
    let title: String
    var secondaryTitle: String?
    var action: () -> Void
    var secondaryAction: () -> Void = {}

    var body: some View {
        VStack(spacing: 12) {
            Button(action: action) {
                Text(title).font(.headline).frame(maxWidth: .infinity, minHeight: 34)
            }
            .buttonStyle(.glassProminent)
            .controlSize(.large)

            if let secondaryTitle {
                Button(secondaryTitle, action: secondaryAction)
                    .font(.subheadline)
            }
        }
        .padding(.horizontal, 20)
        .padding(.bottom, 8)
    }
}

// MARK: - Fallback for older deployment targets

extension View {
    @ViewBuilder
    func glassOrMaterial(in shape: some Shape = Capsule()) -> some View {
        if #available(iOS 26, macOS 26, *) {
            glassEffect(.regular, in: shape)
        } else {
            background(.regularMaterial, in: shape)
        }
    }
}

// MARK: - Demo

@available(iOS 26, macOS 26, *)
private struct GlassDemo: View {
    @State private var zoom = 3

    var body: some View {
        ZStack {
            LinearGradient(colors: [.indigo, .teal], startPoint: .top, endPoint: .bottom)
                .ignoresSafeArea()
            VStack {
                HStack {
                    Spacer()
                    GlassStepper(value: $zoom)
                }
                Spacer()
                FloatingToolCluster(tools: [
                    .init(id: "pen", title: "Pen", systemImage: "pencil"),
                    .init(id: "shape", title: "Shapes", systemImage: "square.on.circle"),
                    .init(id: "text", title: "Text", systemImage: "textformat"),
                ])
                BottomPrimaryAction(title: "Continue", secondaryTitle: "Not Now") {}
            }
            .padding()
        }
    }
}

#Preview {
    if #available(iOS 26, macOS 26, *) { GlassDemo() }
}
