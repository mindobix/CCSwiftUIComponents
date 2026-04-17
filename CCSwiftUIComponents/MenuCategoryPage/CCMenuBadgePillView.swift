//
//  CCMenuBadgePillView.swift
//  CCSwiftUIComponents
//
//  Fully-rounded badge capsule for menu category rows.
//  Renders "DIGITAL ONLY" or "NEW" in dark brown with white text.
//

import SwiftUI

@available(iOS 17.0, *)
public struct CCMenuBadgePillView: View {
    let badge: CCMenuBadgeType
    let colors: CCMenuCategoryColors

    public init(badge: CCMenuBadgeType, colors: CCMenuCategoryColors = .default) {
        self.badge = badge
        self.colors = colors
    }

    public var body: some View {
        Text(badge.label)
            .font(.system(size: 10, weight: .bold))
            .tracking(0.8)
            .foregroundStyle(.white)
            .padding(.horizontal, 10)
            .padding(.vertical, 4)
            .background(colors.brandDark)
            .clipShape(Capsule())
    }
}

// MARK: - Preview

@available(iOS 17.0, *)
#Preview("Badge Variants") {
    VStack(spacing: 16) {
        CCMenuBadgePillView(badge: .digitalOnly)
        CCMenuBadgePillView(badge: .new)
    }
    .padding()
    .background(.white)
}
