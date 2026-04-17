//
//  CCMenuItemPageView.swift
//  CCSwiftUIComponents
//
//  "Build Your ___" ingredient selection screen with custom nav bar, hero header,
//  scrollable single-select list, and floating "Add to Bag" CTA.
//  Inspired by Chipotle's iOS build flow.
//

import SwiftUI

@available(iOS 17.0, *)
public struct CCMenuItemPageView: View {
    let config: CCMenuItemPageConfig
    let items: [CCMenuItem]
    @Binding var selectedItemID: String?
    let colors: CCMenuItemPageColors

    public init(
        config: CCMenuItemPageConfig,
        items: [CCMenuItem],
        selectedItemID: Binding<String?>,
        colors: CCMenuItemPageColors = .default
    ) {
        self.config = config
        self.items = items
        self._selectedItemID = selectedItemID
        self.colors = colors
    }

    private var selectedItem: CCMenuItem? {
        items.first { $0.id == selectedItemID }
    }

    public var body: some View {
        VStack(spacing: 0) {
            navigationBar

            ScrollView(.vertical, showsIndicators: false) {
                VStack(spacing: 0) {
                    heroSection
                    sectionHeader
                    itemList
                }
            }
            .safeAreaInset(edge: .bottom) {
                addToBagButton
                    .padding(.horizontal, 16)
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
        HStack {
            Button(action: config.onBackTapped) {
                Image(systemName: "chevron.left")
                    .font(.system(size: 18, weight: .medium))
                    .foregroundStyle(colors.primaryBrown)
                    .frame(width: 44, height: 44)
            }
            .padding(.leading, 8)
            .accessibilityLabel("Back")

            Spacer()

            Button(action: config.onNutritionTapped) {
                HStack(spacing: 6) {
                    Text("NUTRITION")
                        .font(.system(size: 13, weight: .medium))
                        .tracking(0.5)
                    Image(systemName: "line.3.horizontal.decrease")
                        .font(.system(size: 14, weight: .medium))
                }
                .foregroundStyle(colors.accentCopper)
                .frame(minHeight: 44)
            }
            .padding(.trailing, 20)
            .accessibilityLabel("View nutrition information")
        }
    }

    // MARK: - Hero Section

    private var heroSection: some View {
        VStack(spacing: 0) {
            VStack(spacing: 2) {
                Text(config.eyebrow)
                    .font(.system(size: 22, weight: .regular))
                    .foregroundStyle(colors.primaryBrown)
                Text(config.title)
                    .font(.system(size: 40, weight: .black))
                    .tracking(0.5)
                    .foregroundStyle(colors.primaryBrown)
            }
            .multilineTextAlignment(.center)
            .padding(.top, 8)
            .padding(.horizontal, 20)

            config.heroImage
                .resizable()
                .scaledToFit()
                .frame(width: 280)
                .foregroundStyle(colors.primaryBrown.opacity(0.2))
                .padding(.top, 24)
                .padding(.bottom, 32)
        }
        .frame(maxWidth: .infinity)
    }

    // MARK: - Section Header

    private var sectionHeader: some View {
        VStack(spacing: 0) {
            Text(config.sectionHeader)
                .font(.system(size: 13, weight: .bold))
                .tracking(0.5)
                .foregroundStyle(colors.primaryBrown)
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(.horizontal, 20)
                .padding(.vertical, 12)

            Rectangle()
                .fill(colors.divider)
                .frame(height: 1)
        }
    }

    // MARK: - Item List

    private var itemList: some View {
        VStack(spacing: 0) {
            ForEach(items) { item in
                CCMenuItemRowView(
                    item: item,
                    isSelected: item.id == selectedItemID,
                    colors: colors,
                    onTap: {
                        withAnimation(.easeInOut(duration: 0.15)) {
                            selectedItemID = item.id
                        }
                    }
                )
                Rectangle()
                    .fill(colors.divider)
                    .frame(height: 1)
            }
        }
    }

    // MARK: - Floating Add to Bag CTA

    private var addToBagButton: some View {
        let isEnabled = selectedItem != nil
        return Button {
            if let item = selectedItem {
                config.onAddToBagTapped(item)
            }
        } label: {
            Text("ADD TO BAG")
                .font(.system(size: 16, weight: .bold))
                .tracking(1.0)
                .foregroundStyle(.white)
                .frame(maxWidth: .infinity)
                .frame(height: 56)
                .background(isEnabled ? colors.primaryBrown : colors.primaryBrown.opacity(0.4))
                .clipShape(Capsule())
                .shadow(color: .black.opacity(0.2), radius: 8, x: 0, y: 2)
        }
        .disabled(!isEnabled)
        .animation(.easeInOut(duration: 0.2), value: isEnabled)
        .accessibilityLabel("Add to bag")
        .accessibilityAddTraits(.isButton)
    }
}

// MARK: - Preview

@available(iOS 17.0, *)
#Preview("Menu Item Page") {
    MenuItemPagePreviewWrapper()
}

@available(iOS 17.0, *)
private struct MenuItemPagePreviewWrapper: View {
    @State private var selectedItemID: String? = nil

    var body: some View {
        CCMenuItemPageView(
            config: MenuItemPageSampleData.config,
            items: MenuItemPageSampleData.items,
            selectedItemID: $selectedItemID
        )
    }
}
