//
//  CCHomePage2Models.swift
//  CCSwiftUIComponents
//
//  Data models for Home Page 2 — hero promo with order-mode selector,
//  recommended restaurant card, and icon tab bar.
//

import SwiftUI

// MARK: - Color Tokens

/// Semantic color tokens for Home Page 2.
public struct CCHomePage2Colors {
    public let brandRed: Color
    public let nearBlack: Color
    public let gray: Color
    public let lightGray: Color
    public let badgeBackground: Color
    public let badgeText: Color
    public let divider: Color

    public init(
        brandRed: Color = Color(hex: 0xDD0031),
        nearBlack: Color = Color(hex: 0x1A1A1A),
        gray: Color = Color(hex: 0x6B6B6B),
        lightGray: Color = Color(hex: 0xE5E5E5),
        badgeBackground: Color = Color(hex: 0xE8F0FB),
        badgeText: Color = Color(hex: 0x1B3A6B),
        divider: Color = Color(hex: 0xE5E5E5)
    ) {
        self.brandRed = brandRed
        self.nearBlack = nearBlack
        self.gray = gray
        self.lightGray = lightGray
        self.badgeBackground = badgeBackground
        self.badgeText = badgeText
        self.divider = divider
    }

    public static let `default` = CCHomePage2Colors()
}

// MARK: - Order Mode

public enum CCOrderMode: String, CaseIterable, Identifiable {
    case pickup = "Pickup"
    case delivery = "Delivery"

    public var id: String { rawValue }
}

// MARK: - Hero Config

/// Hero section configuration with eyebrow, headline, and background image.
public struct CCHomePage2Hero {
    public let eyebrowText: String
    public let headlineText: String
    public let image: Image

    public init(eyebrowText: String, headlineText: String, image: Image) {
        self.eyebrowText = eyebrowText
        self.headlineText = headlineText
        self.image = image
    }
}

// MARK: - Recommended Restaurant

/// A recommended restaurant displayed on the home screen.
public struct CCRecommendedRestaurant {
    public let name: String
    public let distance: String
    public let icon: Image?

    public init(name: String, distance: String, icon: Image? = nil) {
        self.name = name
        self.distance = distance
        self.icon = icon
    }
}

// MARK: - Tab Item

/// A tab item with icon and label for the bottom tab bar.
public struct CCHomePage2Tab: Identifiable, Hashable {
    public let id: String
    public let title: String
    public let systemIcon: String

    public init(id: String, title: String, systemIcon: String) {
        self.id = id
        self.title = title
        self.systemIcon = systemIcon
    }
}

// MARK: - Actions

/// Callbacks for all interactive elements on Home Page 2.
public struct CCHomePage2Actions {
    public let onChangeRestaurant: () -> Void
    public let onStartOrder: (CCOrderMode) -> Void
    public let onCateringTapped: () -> Void

    public init(
        onChangeRestaurant: @escaping () -> Void = {},
        onStartOrder: @escaping (CCOrderMode) -> Void = { _ in },
        onCateringTapped: @escaping () -> Void = {}
    ) {
        self.onChangeRestaurant = onChangeRestaurant
        self.onStartOrder = onStartOrder
        self.onCateringTapped = onCateringTapped
    }
}
