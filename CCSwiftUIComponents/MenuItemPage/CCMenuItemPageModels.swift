//
//  CCMenuItemPageModels.swift
//  CCSwiftUIComponents
//
//  Data models for the Menu Item Page — Chipotle-inspired protein/ingredient
//  selection step in the "Build Your" order flow.
//

import SwiftUI

// MARK: - Color Tokens

/// Semantic color tokens for the menu item page design system.
public struct CCMenuItemPageColors {
    public let primaryBrown: Color       // Titles, CTA background, badge background
    public let accentCopper: Color       // Nutrition link
    public let secondaryText: Color      // Calories, taglines
    public let divider: Color            // Hairline separators
    public let surface: Color            // Page and row background
    public let selectedSurface: Color    // Tint for a selected row

    public init(
        primaryBrown: Color = Color(hex: 0x451400),
        accentCopper: Color = Color(hex: 0xA8743E),
        secondaryText: Color = Color(hex: 0x7A7A7A),
        divider: Color = Color(hex: 0xE5E5E5),
        surface: Color = .white,
        selectedSurface: Color = Color(hex: 0x451400, opacity: 0.05)
    ) {
        self.primaryBrown = primaryBrown
        self.accentCopper = accentCopper
        self.secondaryText = secondaryText
        self.divider = divider
        self.surface = surface
        self.selectedSurface = selectedSurface
    }

    public static let `default` = CCMenuItemPageColors()
}

// MARK: - Menu Item

/// A single selectable protein, veggie, or ingredient option.
public struct CCMenuItem: Identifiable {
    public let id: String
    public let image: Image
    public let name: String
    public let badge: String?     // e.g. "LIMITED TIME" — nil hides the pill
    public let tagline: String?   // e.g. "Where Fire Meets Flavor" — nil hides the line
    public let price: Double
    public let calories: Int

    public init(
        id: String = UUID().uuidString,
        image: Image,
        name: String,
        badge: String? = nil,
        tagline: String? = nil,
        price: Double,
        calories: Int
    ) {
        self.id = id
        self.image = image
        self.name = name
        self.badge = badge
        self.tagline = tagline
        self.price = price
        self.calories = calories
    }

    var formattedPrice: String { String(format: "$%.2f", price) }
}

// MARK: - Page Configuration

/// Static configuration for a Menu Item Page instance.
public struct CCMenuItemPageConfig {
    public let eyebrow: String
    public let title: String
    public let heroImage: Image
    public let sectionHeader: String
    public let onBackTapped: () -> Void
    public let onNutritionTapped: () -> Void
    public let onAddToBagTapped: (CCMenuItem) -> Void

    public init(
        eyebrow: String = "Build Your",
        title: String,
        heroImage: Image,
        sectionHeader: String = "PROTEIN OR VEGGIE",
        onBackTapped: @escaping () -> Void = {},
        onNutritionTapped: @escaping () -> Void = {},
        onAddToBagTapped: @escaping (CCMenuItem) -> Void = { _ in }
    ) {
        self.eyebrow = eyebrow
        self.title = title
        self.heroImage = heroImage
        self.sectionHeader = sectionHeader
        self.onBackTapped = onBackTapped
        self.onNutritionTapped = onNutritionTapped
        self.onAddToBagTapped = onAddToBagTapped
    }
}
