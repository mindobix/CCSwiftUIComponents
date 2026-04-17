//
//  CCMenuItemDetailPageModels.swift
//  CCSwiftUIComponents
//
//  Data models for the Menu Item Detail Page — Chipotle-inspired multi-step
//  "Build Your Own" ingredient selection screen with horizontal category tabs.
//
//  Reuses CCMenuItem from CCMenuItemPageModels for item data.
//

import SwiftUI

// MARK: - Color Tokens

/// Semantic color tokens for the menu item detail page.
public struct CCMenuItemDetailColors {
    public let primaryBrown: Color       // Nav title, item names, CTA background
    public let accentOrange: Color       // Top-right customization icon
    public let secondaryText: Color      // Taglines, calories
    public let divider: Color            // Tab bar hairline separator
    public let surface: Color            // Page background
    public let selectedSurface: Color    // Tint on selected row
    public let inactiveTab: Color        // Muted tab label color

    public init(
        primaryBrown: Color = Color(hex: 0x3D1F0E),
        accentOrange: Color = Color(hex: 0xC8532E),
        secondaryText: Color = Color(hex: 0x8A8580),
        divider: Color = Color(hex: 0xE5E0D8),
        surface: Color = .white,
        selectedSurface: Color = Color(hex: 0x3D1F0E, opacity: 0.05),
        inactiveTab: Color = Color(hex: 0x3D1F0E, opacity: 0.45)
    ) {
        self.primaryBrown = primaryBrown
        self.accentOrange = accentOrange
        self.secondaryText = secondaryText
        self.divider = divider
        self.surface = surface
        self.selectedSurface = selectedSurface
        self.inactiveTab = inactiveTab
    }

    public static let `default` = CCMenuItemDetailColors()
}

// MARK: - Builder Tab

/// A single step in the horizontal build-flow tab bar.
public struct CCMenuBuilderTab: Identifiable, Hashable {
    public let id: String
    public let title: String

    public init(id: String, title: String) {
        self.id = id
        self.title = title
    }
}

// MARK: - Page Configuration

/// Static configuration for a Menu Item Detail Page instance.
public struct CCMenuItemDetailPageConfig {
    public let builderTitle: String          // e.g. "BURRITO"
    public let onBackTapped: () -> Void
    public let onBuildSummaryTapped: () -> Void
    public let onAddToBagTapped: (CCMenuItem?) -> Void

    public init(
        builderTitle: String,
        onBackTapped: @escaping () -> Void = {},
        onBuildSummaryTapped: @escaping () -> Void = {},
        onAddToBagTapped: @escaping (CCMenuItem?) -> Void = { _ in }
    ) {
        self.builderTitle = builderTitle
        self.onBackTapped = onBackTapped
        self.onBuildSummaryTapped = onBuildSummaryTapped
        self.onAddToBagTapped = onAddToBagTapped
    }
}
