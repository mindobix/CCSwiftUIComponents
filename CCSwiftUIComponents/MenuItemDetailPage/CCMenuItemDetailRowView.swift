//
//  CCMenuItemDetailRowView.swift
//  CCSwiftUIComponents
//
//  A single ingredient row for the detail builder screen: two decorative dots,
//  food-cutout thumbnail (no circular clip), optional badge pill, name,
//  optional tagline, price and calories. No visible divider — whitespace separates rows.
//

import SwiftUI

@available(iOS 17.0, *)
public struct CCMenuItemDetailRowView: View {
    let item: CCMenuItem
    let isSelected: Bool
    let colors: CCMenuItemDetailColors
    let onTap: () -> Void

    public init(
        item: CCMenuItem,
        isSelected: Bool,
        colors: CCMenuItemDetailColors = .default,
        onTap: @escaping () -> Void
    ) {
        self.item = item
        self.isSelected = isSelected
        self.colors = colors
        self.onTap = onTap
    }

    public var body: some View {
        Button(action: onTap) {
            HStack(alignment: .center, spacing: 0) {
                rowIndicator
                    .frame(width: 14)
                    .padding(.leading, 10)

                item.image
                    .resizable()
                    .scaledToFit()
                    .frame(width: 88, height: 88)
                    .foregroundStyle(colors.primaryBrown.opacity(0.25))
                    .padding(.leading, 16)

                textBlock
                    .padding(.leading, 16)
                    .padding(.trailing, 20)
                    .frame(maxWidth: .infinity, alignment: .leading)
            }
            .padding(.vertical, 14)
            .background(isSelected ? colors.selectedSurface : colors.surface)
        }
        .buttonStyle(CCDetailRowButtonStyle(colors: colors))
        .accessibilityLabel(rowAccessibilityLabel)
    }

    // MARK: - Row indicator (decorative dots or selection check)

    private var rowIndicator: some View {
        Group {
            if isSelected {
                Image(systemName: "checkmark.circle.fill")
                    .font(.system(size: 16, weight: .medium))
                    .foregroundStyle(colors.primaryBrown)
            } else {
                decorativeDots
            }
        }
    }

    private var decorativeDots: some View {
        VStack(spacing: 5) {
            Circle()
                .fill(Color(hex: 0xC4BFB9))
                .frame(width: 5, height: 5)
            Circle()
                .fill(Color(hex: 0xC4BFB9))
                .frame(width: 5, height: 5)
        }
    }

    // MARK: - Text block

    private var textBlock: some View {
        VStack(alignment: .leading, spacing: 4) {
            if let badge = item.badge {
                badgePill(badge)
            }
            Text(item.name)
                .font(.system(size: 18, weight: .bold))
                .tracking(0.3)
                .foregroundStyle(colors.primaryBrown)
                .lineLimit(2)
                .fixedSize(horizontal: false, vertical: true)
            if let tagline = item.tagline {
                Text(tagline)
                    .font(.system(size: 14, weight: .regular))
                    .foregroundStyle(colors.secondaryText)
                    .lineLimit(1)
            }
            priceCalorieRow
        }
    }

    private func badgePill(_ text: String) -> some View {
        Text(text)
            .font(.system(size: 10, weight: .bold))
            .tracking(0.5)
            .foregroundStyle(.white)
            .padding(.horizontal, 10)
            .padding(.vertical, 4)
            .background(colors.primaryBrown)
            .clipShape(Capsule())
    }

    private var priceCalorieRow: some View {
        HStack(spacing: 12) {
            Text(item.formattedPrice)
                .font(.system(size: 15, weight: .bold))
                .foregroundStyle(colors.primaryBrown)
            Text("\(item.calories) cal")
                .font(.system(size: 14, weight: .regular))
                .foregroundStyle(colors.secondaryText)
        }
    }

    // MARK: - Accessibility

    private var rowAccessibilityLabel: String {
        var parts: [String] = [item.name]
        if let badge = item.badge { parts.append(badge.lowercased()) }
        if let tagline = item.tagline { parts.append(tagline) }
        parts.append(item.formattedPrice)
        parts.append("\(item.calories) calories")
        return parts.joined(separator: ", ")
    }
}

// MARK: - Press-tint Button Style

@available(iOS 17.0, *)
private struct CCDetailRowButtonStyle: ButtonStyle {
    let colors: CCMenuItemDetailColors

    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .overlay(configuration.isPressed ? Color.black.opacity(0.04) : Color.clear)
    }
}

// MARK: - Preview

@available(iOS 17.0, *)
#Preview("Detail Row Variants") {
    VStack(spacing: 0) {
        CCMenuItemDetailRowView(
            item: CCMenuItem(
                image: Image(systemName: "flame.fill"),
                name: "CHICKEN AL PASTOR",
                badge: "LIMITED TIME",
                tagline: "Where Fire Meets Flavor",
                price: 9.20,
                calories: 200
            ),
            isSelected: true,
            onTap: {}
        )
        CCMenuItemDetailRowView(
            item: CCMenuItem(
                image: Image(systemName: "bird.fill"),
                name: "CHICKEN",
                price: 8.60,
                calories: 180
            ),
            isSelected: false,
            onTap: {}
        )
        CCMenuItemDetailRowView(
            item: CCMenuItem(
                image: Image(systemName: "leaf.fill"),
                name: "SOFRITAS",
                tagline: "Plant-Based Protein",
                price: 8.60,
                calories: 150
            ),
            isSelected: false,
            onTap: {}
        )
    }
}
