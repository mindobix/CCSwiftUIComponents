//
//  CCMenuItemDetailPageView.swift
//  CCSwiftUIComponents
//
//  Multi-step "Build Your Own" ingredient selection screen.
//  Features: centered-title nav bar, horizontally scrollable build-step tab bar,
//  ingredient list with floating "Add to Bag" CTA.
//  Inspired by Chipotle's iOS builder flow.
//

import SwiftUI

@available(iOS 17.0, *)
public struct CCMenuItemDetailPageView: View {
    let config: CCMenuItemDetailPageConfig
    let tabs: [CCMenuBuilderTab]
    let items: [CCMenuItem]
    @Binding var selectedTabID: String
    @Binding var selectedItemID: String?
    let colors: CCMenuItemDetailColors

    public init(
        config: CCMenuItemDetailPageConfig,
        tabs: [CCMenuBuilderTab],
        items: [CCMenuItem],
        selectedTabID: Binding<String>,
        selectedItemID: Binding<String?>,
        colors: CCMenuItemDetailColors = .default
    ) {
        self.config = config
        self.tabs = tabs
        self.items = items
        self._selectedTabID = selectedTabID
        self._selectedItemID = selectedItemID
        self.colors = colors
    }

    private var selectedItem: CCMenuItem? {
        items.first { $0.id == selectedItemID }
    }

    public var body: some View {
        VStack(spacing: 0) {
            navigationBar
            categoryTabBar
            Rectangle()
                .fill(colors.divider)
                .frame(height: 1)

            ScrollView(.vertical, showsIndicators: false) {
                LazyVStack(spacing: 0) {
                    ForEach(items) { item in
                        CCMenuItemDetailRowView(
                            item: item,
                            isSelected: item.id == selectedItemID,
                            colors: colors,
                            onTap: {
                                withAnimation(.easeInOut(duration: 0.15)) {
                                    selectedItemID = item.id
                                }
                            }
                        )
                    }
                }
            }
            .safeAreaInset(edge: .bottom) {
                addToBagButton
                    .padding(.horizontal, 24)
                    .padding(.top, 8)
                    .padding(.bottom, 16)
                    .background(colors.surface)
            }
        }
        .background(colors.surface)
        .toolbar(.hidden, for: .navigationBar)
    }

    // MARK: - Navigation Bar

    private var navigationBar: some View {
        ZStack {
            // Centered title
            Text(config.builderTitle)
                .font(.system(size: 16, weight: .bold))
                .tracking(1.5)
                .foregroundStyle(colors.primaryBrown)

            HStack {
                Button(action: config.onBackTapped) {
                    Image(systemName: "chevron.left")
                        .font(.system(size: 20, weight: .medium))
                        .foregroundStyle(colors.primaryBrown)
                        .frame(width: 44, height: 44)
                }
                .padding(.leading, 8)
                .accessibilityLabel("Back")

                Spacer()

                Button(action: config.onBuildSummaryTapped) {
                    Image(systemName: "slider.horizontal.3")
                        .font(.system(size: 20, weight: .medium))
                        .foregroundStyle(colors.accentOrange)
                        .frame(width: 44, height: 44)
                }
                .padding(.trailing, 8)
                .accessibilityLabel("View build summary")
            }
        }
        .frame(height: 56)
    }

    // MARK: - Horizontal Category Tab Bar

    private var categoryTabBar: some View {
        ScrollViewReader { proxy in
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 24) {
                    ForEach(tabs) { tab in
                        tabLabel(tab: tab, isActive: tab.id == selectedTabID)
                            .id(tab.id)
                    }
                }
                .padding(.horizontal, 16)
                .frame(height: 48)
            }
            .onChange(of: selectedTabID) { _, newID in
                withAnimation(.easeInOut(duration: 0.25)) {
                    proxy.scrollTo(newID, anchor: .center)
                }
            }
        }
    }

    private func tabLabel(tab: CCMenuBuilderTab, isActive: Bool) -> some View {
        Button {
            withAnimation(.easeInOut(duration: 0.2)) {
                selectedTabID = tab.id
            }
        } label: {
            Text(tab.title)
                .font(.system(size: 13, weight: isActive ? .bold : .semibold))
                .tracking(0.5)
                .foregroundStyle(isActive ? colors.primaryBrown : colors.inactiveTab)
                .fixedSize()
                .frame(height: 48)
        }
        .buttonStyle(.plain)
        .accessibilityAddTraits(isActive ? [.isButton, .isSelected] : .isButton)
    }

    // MARK: - Floating Add to Bag CTA

    private var addToBagButton: some View {
        Button {
            config.onAddToBagTapped(selectedItem)
        } label: {
            Text("ADD TO BAG")
                .font(.system(size: 16, weight: .bold))
                .tracking(1.5)
                .foregroundStyle(.white)
                .frame(maxWidth: .infinity)
                .frame(height: 56)
                .background(colors.primaryBrown)
                .clipShape(Capsule())
                .shadow(color: .black.opacity(0.18), radius: 8, x: 0, y: 3)
        }
        .accessibilityLabel("Add to bag")
        .accessibilityHint("Adds your current selections to the bag")
    }
}

// MARK: - Preview

@available(iOS 17.0, *)
#Preview("Menu Item Detail Page") {
    MenuItemDetailPreviewWrapper()
}

@available(iOS 17.0, *)
private struct MenuItemDetailPreviewWrapper: View {
    @State private var selectedTabID = "protein"
    @State private var selectedItemID: String? = nil

    var body: some View {
        CCMenuItemDetailPageView(
            config: MenuItemDetailPageSampleData.config,
            tabs: MenuItemDetailPageSampleData.tabs,
            items: MenuItemDetailPageSampleData.items,
            selectedTabID: $selectedTabID,
            selectedItemID: $selectedItemID
        )
    }
}
