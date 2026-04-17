//
//  CCMenuCategoryRowView.swift
//  CCSwiftUIComponents
//
//  Horizontal row displaying a product image, optional badge pill,
//  bold title, and optional subtitle for a menu category entry.
//

import SwiftUI

@available(iOS 17.0, *)
public struct CCMenuCategoryRowView: View {
    let category: CCMenuCategory
    let colors: CCMenuCategoryColors

    public init(category: CCMenuCategory, colors: CCMenuCategoryColors = .default) {
        self.category = category
        self.colors = colors
    }

    public var body: some View {
        Button(action: category.onTap) {
            HStack(spacing: 0) {
                imageArea
                textBlock
            }
            .frame(minHeight: 160)
            .background(colors.surface)
        }
        .buttonStyle(CCMenuRowButtonStyle())
        .accessibilityLabel(rowAccessibilityLabel)
    }

    // MARK: - Image (~155pt wide, aspect-fit)

    private var imageArea: some View {
        category.image
            .resizable()
            .scaledToFit()
            .frame(width: 155, height: 140)
            .foregroundStyle(colors.brandDark.opacity(0.25))
    }

    // MARK: - Text block (badge → title → subtitle)

    private var textBlock: some View {
        VStack(alignment: .leading, spacing: 0) {
            if let badge = category.badge {
                CCMenuBadgePillView(badge: badge, colors: colors)
                Spacer().frame(height: 8)
            }
            Text(category.title)
                .font(.system(size: 22, weight: .bold))
                .tracking(0.5)
                .foregroundStyle(colors.brandDark)
                .lineLimit(2)
                .fixedSize(horizontal: false, vertical: true)
            if let subtitle = category.subtitle {
                Spacer().frame(height: 4)
                Text(subtitle)
                    .font(.system(size: 14, weight: .regular))
                    .foregroundStyle(colors.secondaryText)
                    .lineLimit(1)
            }
        }
        .padding(.leading, 16)
        .padding(.trailing, 20)
        .frame(maxWidth: .infinity, alignment: .leading)
    }

    // MARK: - Accessibility

    private var rowAccessibilityLabel: String {
        var parts: [String] = [category.title]
        if let subtitle = category.subtitle { parts.append(subtitle) }
        if let badge = category.badge {
            switch badge {
            case .digitalOnly: parts.append("digital only")
            case .new: parts.append("new")
            }
        }
        parts.append("button")
        return parts.joined(separator: ", ")
    }
}

// MARK: - Press-tint Button Style

@available(iOS 17.0, *)
private struct CCMenuRowButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .overlay(configuration.isPressed ? Color.black.opacity(0.06) : Color.clear)
    }
}

// MARK: - Preview

@available(iOS 17.0, *)
#Preview("Category Row Variants") {
    VStack(spacing: 0) {
        CCMenuCategoryRowView(
            category: CCMenuCategory(
                image: Image(systemName: "tray.2.fill"),
                title: "BUILD-YOUR-OWN",
                subtitle: "Serves 4-6 people",
                badge: .digitalOnly
            )
        )
        Divider()
        CCMenuCategoryRowView(
            category: CCMenuCategory(
                image: Image(systemName: "cylinder.fill"),
                title: "BURRITO"
            )
        )
        Divider()
        CCMenuCategoryRowView(
            category: CCMenuCategory(
                image: Image(systemName: "figure.strengthtraining.traditional"),
                title: "HIGH PROTEIN MENU",
                badge: .new
            )
        )
    }
}
