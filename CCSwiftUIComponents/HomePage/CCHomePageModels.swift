//
//  CCHomePageModels.swift
//  CCSwiftUIComponents
//
//  Data models for the Home Page component.
//

import SwiftUI

// MARK: - Color Tokens

/// Semantic color tokens for the home page design system.
public struct CCHomePageColors {
    public let brown: Color
    public let red: Color
    public let cream: Color
    public let mutedText: Color
    public let divider: Color

    public init(
        brown: Color = Color(hex: 0x3C1E0F),
        red: Color = Color(hex: 0xA81F12),
        cream: Color = Color(hex: 0xF7F5F2),
        mutedText: Color = Color(hex: 0x8A7E73),
        divider: Color = Color(hex: 0xE5E0D9)
    ) {
        self.brown = brown
        self.red = red
        self.cream = cream
        self.mutedText = mutedText
        self.divider = divider
    }

    public static let `default` = CCHomePageColors()
}

// MARK: - Header

/// Configuration for the home page header bar.
public struct CCHomePageHeaderConfig {
    public let orderMethodTitle: String
    public let onProfileTapped: () -> Void
    public let onOrderMethodTapped: () -> Void
    public let onBagTapped: () -> Void

    public init(
        orderMethodTitle: String = "PICKUP OR DELIVERY",
        onProfileTapped: @escaping () -> Void = {},
        onOrderMethodTapped: @escaping () -> Void = {},
        onBagTapped: @escaping () -> Void = {}
    ) {
        self.orderMethodTitle = orderMethodTitle
        self.onProfileTapped = onProfileTapped
        self.onOrderMethodTapped = onOrderMethodTapped
        self.onBagTapped = onBagTapped
    }
}

// MARK: - Hero Promo

/// A hero promotional card displayed prominently at the top of the home page.
public struct CCHeroPromo: Identifiable {
    public let id: String
    public let eyebrowText: String
    public let headlineLines: [String]
    public let image: Image

    public init(
        id: String = UUID().uuidString,
        eyebrowText: String,
        headlineLines: [String],
        image: Image
    ) {
        self.id = id
        self.eyebrowText = eyebrowText
        self.headlineLines = headlineLines
        self.image = image
    }
}

// MARK: - Promo Tile

/// A secondary promotional tile with image and text overlay.
public struct CCPromoTile: Identifiable {
    public let id: String
    public let image: Image
    public let primaryText: String
    public let secondaryText: String
    public let onTapped: () -> Void

    public init(
        id: String = UUID().uuidString,
        image: Image,
        primaryText: String,
        secondaryText: String = "TAP FOR TERMS",
        onTapped: @escaping () -> Void = {}
    ) {
        self.id = id
        self.image = image
        self.primaryText = primaryText
        self.secondaryText = secondaryText
        self.onTapped = onTapped
    }
}

// MARK: - Tab Item

/// A tab item in the bottom tab bar.
public struct CCHomePageTab: Identifiable, Hashable {
    public let id: String
    public let title: String

    public init(id: String, title: String) {
        self.id = id
        self.title = title
    }
}

// MARK: - Color Extension

extension Color {
    public init(hex: UInt, opacity: Double = 1.0) {
        self.init(
            .sRGB,
            red: Double((hex >> 16) & 0xFF) / 255.0,
            green: Double((hex >> 8) & 0xFF) / 255.0,
            blue: Double(hex & 0xFF) / 255.0,
            opacity: opacity
        )
    }
}
