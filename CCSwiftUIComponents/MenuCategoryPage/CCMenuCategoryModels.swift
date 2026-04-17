//
//  CCMenuCategoryModels.swift
//  CCSwiftUIComponents
//
//  Data models for the Menu Category Page — Chipotle-inspired menu browsing screen.
//

import SwiftUI

// MARK: - Color Tokens

/// Semantic color tokens for the menu category page design system.
public struct CCMenuCategoryColors {
    public let brandAccent: Color
    public let brandDark: Color
    public let brandPrimaryDark: Color
    public let secondaryText: Color
    public let surface: Color
    public let border: Color

    public init(
        brandAccent: Color = Color(hex: 0xA9784C),
        brandDark: Color = Color(hex: 0x3D2415),
        brandPrimaryDark: Color = Color(hex: 0x6B2C1A),
        secondaryText: Color = Color(hex: 0x5C4A3E),
        surface: Color = .white,
        border: Color = Color(hex: 0xE5E0D9)
    ) {
        self.brandAccent = brandAccent
        self.brandDark = brandDark
        self.brandPrimaryDark = brandPrimaryDark
        self.secondaryText = secondaryText
        self.surface = surface
        self.border = border
    }

    public static let `default` = CCMenuCategoryColors()
}

// MARK: - Badge Type

/// Badge variants displayed on a menu category row.
public enum CCMenuBadgeType {
    case digitalOnly
    case new

    var label: String {
        switch self {
        case .digitalOnly: return "DIGITAL ONLY"
        case .new: return "NEW"
        }
    }
}

// MARK: - Menu Category

/// A top-level menu category item shown in the browse list.
public struct CCMenuCategory: Identifiable {
    public let id: String
    public let image: Image
    public let title: String
    public let subtitle: String?
    public let badge: CCMenuBadgeType?
    public let onTap: () -> Void

    public init(
        id: String = UUID().uuidString,
        image: Image,
        title: String,
        subtitle: String? = nil,
        badge: CCMenuBadgeType? = nil,
        onTap: @escaping () -> Void = {}
    ) {
        self.id = id
        self.image = image
        self.title = title
        self.subtitle = subtitle
        self.badge = badge
        self.onTap = onTap
    }
}

// MARK: - Tab Item

/// A tab item in the menu category bottom tab bar.
public struct CCMenuCategoryTab: Identifiable, Hashable {
    public let id: String
    public let title: String

    public init(id: String, title: String) {
        self.id = id
        self.title = title
    }
}
