//
//  CCHomePageTabBar.swift
//  CCSwiftUIComponents
//
//  Persistent bottom tab bar with text-only tabs and active indicator.
//

import SwiftUI

@available(iOS 17.0, *)
public struct CCHomePageTabBar: View {
    let tabs: [CCHomePageTab]
    @Binding var selectedTabID: String
    let colors: CCHomePageColors

    public init(
        tabs: [CCHomePageTab],
        selectedTabID: Binding<String>,
        colors: CCHomePageColors = .default
    ) {
        self.tabs = tabs
        self._selectedTabID = selectedTabID
        self.colors = colors
    }

    public var body: some View {
        VStack(spacing: 0) {
            // Hairline divider
            Rectangle()
                .fill(colors.divider)
                .frame(height: 0.5)

            HStack(spacing: 0) {
                ForEach(tabs) { tab in
                    let isActive = tab.id == selectedTabID

                    Button {
                        withAnimation(.easeInOut(duration: 0.2)) {
                            selectedTabID = tab.id
                        }
                    } label: {
                        VStack(spacing: 4) {
                            Text(tab.title)
                                .font(.system(size: 13, weight: isActive ? .bold : .medium))
                                .foregroundStyle(isActive ? colors.red : colors.brown)

                            // Active indicator bar
                            RoundedRectangle(cornerRadius: 1)
                                .fill(isActive ? colors.red : .clear)
                                .frame(width: 24, height: 2)
                        }
                        .frame(maxWidth: .infinity)
                        .frame(minHeight: 44)
                    }
                    .accessibilityAddTraits(isActive ? [.isButton, .isSelected] : .isButton)
                }
            }
            .padding(.horizontal, 8)
            .padding(.top, 8)
            .padding(.bottom, 4)
            .background(.white)
        }
    }
}
