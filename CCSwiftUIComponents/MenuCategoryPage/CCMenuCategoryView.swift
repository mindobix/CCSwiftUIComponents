//
//  CCMenuCategoryView.swift
//  CCSwiftUIComponents
//
//  Menu browse screen: Group Order entry row, scrollable category list,
//  and persistent bottom tab bar. Inspired by Chipotle's iOS Menu tab.
//

import SwiftUI

@available(iOS 17.0, *)
public struct CCMenuCategoryView: View {
    let categories: [CCMenuCategory]
    let tabs: [CCMenuCategoryTab]
    let onGroupOrderTapped: () -> Void
    @Binding var selectedTabID: String
    let colors: CCMenuCategoryColors

    public init(
        categories: [CCMenuCategory],
        tabs: [CCMenuCategoryTab],
        onGroupOrderTapped: @escaping () -> Void = {},
        selectedTabID: Binding<String>,
        colors: CCMenuCategoryColors = .default
    ) {
        self.categories = categories
        self.tabs = tabs
        self.onGroupOrderTapped = onGroupOrderTapped
        self._selectedTabID = selectedTabID
        self.colors = colors
    }

    public var body: some View {
        VStack(spacing: 0) {
            ScrollView(.vertical, showsIndicators: false) {
                LazyVStack(alignment: .leading, spacing: 0) {
                    groupOrderRow
                        .padding(.top, 24)

                    ForEach(Array(categories.enumerated()), id: \.element.id) { index, category in
                        CCMenuCategoryRowView(category: category, colors: colors)
                        if index < categories.count - 1 {
                            Spacer().frame(height: 16)
                        }
                    }

                    Spacer().frame(height: 16)
                }
            }

            CCMenuCategoryTabBar(
                tabs: tabs,
                selectedTabID: $selectedTabID,
                colors: colors
            )
        }
        .background(colors.surface)
    }

    // MARK: - Group Order Entry Row

    private var groupOrderRow: some View {
        Button(action: onGroupOrderTapped) {
            HStack(spacing: 8) {
                Image(systemName: "person.badge.plus")
                    .font(.system(size: 16, weight: .medium))
                    .foregroundStyle(colors.brandAccent)

                Text("GROUP")
                    .font(.system(size: 13, weight: .bold))
                    .tracking(1.2)
                    .foregroundStyle(colors.brandAccent)
            }
            .padding(.horizontal, 20)
            .frame(maxWidth: .infinity, minHeight: 44, alignment: .leading)
        }
        .buttonStyle(.plain)
        .accessibilityLabel("Group order")
    }
}

// MARK: - Tab Bar

@available(iOS 17.0, *)
struct CCMenuCategoryTabBar: View {
    let tabs: [CCMenuCategoryTab]
    @Binding var selectedTabID: String
    let colors: CCMenuCategoryColors

    var body: some View {
        VStack(spacing: 0) {
            Rectangle()
                .fill(colors.border)
                .frame(height: 0.5)

            HStack(spacing: 0) {
                ForEach(tabs) { tab in
                    tabButton(tab: tab, isActive: tab.id == selectedTabID)
                }
            }
            .padding(.horizontal, 8)
            .padding(.top, 8)
            .padding(.bottom, 4)
            .background(colors.surface)
        }
        .background(colors.surface)
    }

    // Label-width underline: fixedSize hugs text, overlay inherits that width.
    private func tabButton(tab: CCMenuCategoryTab, isActive: Bool) -> some View {
        Button {
            withAnimation(.easeInOut(duration: 0.2)) {
                selectedTabID = tab.id
            }
        } label: {
            Text(tab.title)
                .font(.system(size: 13, weight: .bold))
                .tracking(0.5)
                .foregroundStyle(colors.brandPrimaryDark)
                .fixedSize()
                .padding(.bottom, 6)
                .overlay(alignment: .bottom) {
                    Rectangle()
                        .fill(isActive ? colors.brandPrimaryDark : Color.clear)
                        .frame(height: 2)
                }
                .frame(maxWidth: .infinity)
                .frame(minHeight: 44)
        }
        .buttonStyle(.plain)
        .accessibilityAddTraits(isActive ? [.isButton, .isSelected] : .isButton)
    }
}

// MARK: - Preview

@available(iOS 17.0, *)
#Preview("Menu Category Page") {
    MenuCategoryPreviewWrapper()
}

@available(iOS 17.0, *)
private struct MenuCategoryPreviewWrapper: View {
    @State private var selectedTab = "menu"

    var body: some View {
        CCMenuCategoryView(
            categories: MenuCategorySampleData.categories,
            tabs: MenuCategorySampleData.tabs,
            selectedTabID: $selectedTab
        )
    }
}
