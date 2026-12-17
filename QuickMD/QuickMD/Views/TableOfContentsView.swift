import SwiftUI

// MARK: - Table of Contents View
// (`ToCEntry` lives in SectionExtractor.swift, next to the section-copy logic.)

/// Sidebar showing document headings with click-to-navigate
struct TableOfContentsView: View {
    let headings: [ToCEntry]
    let onSelect: (String) -> Void
    var onCopy: ((ToCEntry) -> Void)? = nil
    let onCollapse: () -> Void
    @Environment(\.colorScheme) private var colorScheme
    @AppStorage("selectedTheme") private var selectedThemeName: String = "Auto"
    @AppStorage(ToCDepth.defaultsKey) private var maxLevel: Int = ToCDepth.all

    private var theme: MarkdownTheme {
        MarkdownTheme.theme(named: selectedThemeName, colorScheme: colorScheme)
    }

    var body: some View {
        let level = ToCDepth.normalized(maxLevel)
        let shown = ToCDepth.visible(headings, maxLevel: level)
        VStack(alignment: .leading, spacing: 0) {
            // Headings list
            ScrollView {
                LazyVStack(alignment: .leading, spacing: 0) {
                    ForEach(shown) { entry in
                        ToCEntryRow(entry: entry, theme: theme, onSelect: {
                            onSelect(entry.id)
                        }, onCopy: onCopy != nil && entry.opensSection ? {
                            onCopy?(entry)
                        } : nil)
                    }
                }
                .padding(.vertical, 4)

                // Every heading is deeper than the chosen depth
                if shown.isEmpty {
                    VStack(alignment: .leading, spacing: 6) {
                        Text(String(localized: "No headings up to H\(level)", comment: "Empty contents sidebar"))
                            .foregroundColor(.secondary)
                        Button("Show All Headings") { maxLevel = ToCDepth.all }
                            .buttonStyle(.link)
                    }
                    .font(.system(size: 11))
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.horizontal, 12)
                }
            }
        }
        .background(Color(hex: "E9EBED"))
        .environment(\.colorScheme, .light)
        .contextMenu {
            Picker("Show Headings", selection: Binding(get: { ToCDepth.normalized(maxLevel) },
                                                       set: { maxLevel = $0 })) {
                ForEach(ToCDepth.choices, id: \.maxLevel) { choice in
                    Text(LocalizedStringKey(choice.title)).tag(choice.maxLevel)
                }
            }
        }
    }
}

// MARK: - ToC Entry Row

/// Individual ToC row with hover-to-reveal copy button
private struct ToCEntryRow: View {
    let entry: ToCEntry
    let theme: MarkdownTheme
    let onSelect: () -> Void
    let onCopy: (() -> Void)?
    @State private var isHovered = false
    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    var body: some View {
        HStack(spacing: 0) {
            Button {
                onSelect()
            } label: {
                // The text the heading shows (markup gone, `Q&amp;A` → `Q&A`).
                Text(entry.shownTitle(renderer: MarkdownRenderer(theme: theme)))
                    // Where the entry stands in the outline: a heading an
                    // item owns is a leaf under its section (`outlineLevel`).
                    .font(.system(size: fontSize(for: entry.outlineLevel),
                                  weight: fontWeight(for: entry.outlineLevel)))
                    .foregroundColor(isHovered ? Color(hex: "252A2E") : Color(hex: "50555B"))
                    .lineLimit(2)
                    .truncationMode(.tail)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .padding(.leading, indentation(for: entry.outlineLevel))
                    .padding(.vertical, 4)
                    .contentShape(Rectangle())
            }
            .buttonStyle(.plain)

            if let onCopy = onCopy {
                Button {
                    onCopy()
                } label: {
                    Image(systemName: "doc.on.doc")
                        .font(.system(size: 10))
                        .foregroundColor(.secondary)
                        .padding(4)
                        .contentShape(Rectangle())
                }
                .buttonStyle(.plain)
                .help("Copy section")
                .opacity(isHovered ? 1 : 0)
                .allowsHitTesting(isHovered)
            }
        }
        .padding(.trailing, 6)
        // Same hover language as the Documents sidebar rows: a quiet rounded
        // fill, inset 4 pt from the panel edges — the copy button alone was
        // the only hover cue and it sits at the far right.
        .background(
            RoundedRectangle(cornerRadius: 4)
                .fill(isHovered ? Color(hex: "D9DEE2") : Color.clear)
                .padding(.horizontal, 4)
        )
        .contentShape(Rectangle())
        .animation(reduceMotion ? nil : .easeInOut(duration: 0.12), value: isHovered)
        .onHover { hovering in
            isHovered = hovering
        }
    }

    private func fontSize(for level: Int) -> CGFloat {
        switch level {
        case 1: return 13
        case 2: return 12
        case 3: return 11.5
        default: return 11.5
        }
    }

    private func fontWeight(for level: Int) -> Font.Weight {
        switch level {
        case 1: return .bold
        case 2: return .semibold
        case 3: return .medium
        default: return .regular
        }
    }

    private func indentation(for level: Int) -> CGFloat {
        CGFloat(9 + (level - 1) * 11)
    }
}
