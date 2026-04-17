//
//  CCMenuItemRowView.swift
//  CCSwiftUIComponents
//
//  A single protein/ingredient row: drag-handle indicator, circular thumbnail,
//  optional badge pill, name, optional tagline, price and calories.
//

import SwiftUI

@available(iOS 17.0, *)
public struct CCMenuItemRowView: View {
    let item: CCMenuItem
    let isSelected: Bool
    let colors: CCMenuItemPageColors
    let onTap: () -> Void

    public init(
        item: CCMenuItem,
        isSelected: Bool,
        colors: CCMenuItemPageColors = .default,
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
                selectionIndicator
                    .frame(width: 16)
                    .padding(.leading, 12)

                item.image
                    .resizable()
                    .scaledToFill()
                    .frame(width: 72, height: 72)
                    .clipShape(Circle())
                    .foregroundStyle(colors.primaryBrown.opacity(0.3))
                    .padding(.leading, 16)

                textBlock
                    .padding(.leading, 16)
                    .padding(.trailing, 20)
                    .frame(maxWidth: .infinity, alignment: .leading)
            }
            .padding(.vertical, 16)
            .background(isSelected ? colors.selectedSurface : colors.surface)
        }
        .buttonStyle(CCMenuItemRowButtonStyle())
        .accessibilityLabel(rowAccessibilityLabel)
    }

    // MARK: - Selection indicator / drag dots

    private var selectionIndicator: some View {
        Group {
            if isSelected {
                Image(systemName: "checkmark.circle.fill")
                    .font(.system(size: 18, weight: .medium))
                    .foregroundStyle(colors.primaryBrown)
            } else {
                dragDots
            }
        }
    }

    private var dragDots: some View {
        VStack(spacing: 4) {
            ForEach(0..<3, id: \.self) { _ in
                Circle()
                    .fill(Color(hex: 0xC8C8C8))
                    .frame(width: 4, height: 4)
            }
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
            .padding(.horizontal, 8)
            .padding(.vertical, 4)
            .background(colors.primaryBrown)
            .clipShape(Capsule())
    }

    private var priceCalorieRow: some View {
        HStack(spacing: 8) {
            Text(item.formattedPrice)
                .font(.system(size: 16, weight: .bold))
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
        parts.append(item.formattedPrice)
        parts.append("\(item.calories) calories")
        return parts.joined(separator: ", ")
    }
}

// MARK: - Press-tint Button Style

@available(iOS 17.0, *)
private struct CCMenuItemRowButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .overlay(configuration.isPressed ? Color.black.opacity(0.04) : Color.clear)
    }
}

// MARK: - Preview

@available(iOS 17.0, *)
#Preview("Row Variants") {
    VStack(spacing: 0) {
        CCMenuItemRowView(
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
        Rectangle().fill(Color(hex: 0xE5E5E5)).frame(height: 1)
        CCMenuItemRowView(
            item: CCMenuItem(
                image: Image(systemName: "bird.fill"),
                name: "CHICKEN",
                price: 8.60,
                calories: 180
            ),
            isSelected: false,
            onTap: {}
        )
        Rectangle().fill(Color(hex: 0xE5E5E5)).frame(height: 1)
        CCMenuItemRowView(
            item: CCMenuItem(
                image: Image(systemName: "bolt.fill"),
                name: "STEAK",
                price: 10.35,
                calories: 150
            ),
            isSelected: false,
            onTap: {}
        )
    }
}
