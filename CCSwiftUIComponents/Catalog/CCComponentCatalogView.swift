//
//  CCComponentCatalogView.swift
//  CCSwiftUIComponents
//
//  A browsable catalog of all available components in the library.
//  Use this view in a demo app or preview to explore every component.
//

import SwiftUI

/// A browsable catalog that showcases every component in CCSwiftUIComponents.
///
/// Embed this in a demo app's root view:
/// ```swift
/// @main
/// struct DemoApp: App {
///     var body: some Scene {
///         WindowGroup {
///             CCComponentCatalogView()
///         }
///     }
/// }
/// ```
@available(iOS 17.0, *)
public struct CCComponentCatalogView: View {

    public init() {}

    public var body: some View {
        NavigationStack {
            List {
                Section("Pages") {
                    NavigationLink {
                        HomePage1DemoView()
                    } label: {
                        VStack(alignment: .leading, spacing: 2) {
                            Text("Home Page Food 1")
                            Text("Inspired by Chipotle App")
                                .font(.caption)
                                .foregroundStyle(.secondary)
                        }
                    }
                    NavigationLink {
                        HomePage2DemoView()
                    } label: {
                        VStack(alignment: .leading, spacing: 2) {
                            Text("Home Page Food 2")
                            Text("Inspired by Chick-fil-A App")
                                .font(.caption)
                                .foregroundStyle(.secondary)
                        }
                    }
                    NavigationLink {
                        MenuCategoryPageDemoView()
                    } label: {
                        VStack(alignment: .leading, spacing: 2) {
                            Text("Menu Category Page")
                            Text("Inspired by Chipotle App")
                                .font(.caption)
                                .foregroundStyle(.secondary)
                        }
                    }
                    NavigationLink {
                        MenuItemPageDemoView()
                    } label: {
                        VStack(alignment: .leading, spacing: 2) {
                            Text("Menu Item Page")
                            Text("Inspired by Chipotle App — Build Your flow")
                                .font(.caption)
                                .foregroundStyle(.secondary)
                        }
                    }
                    NavigationLink {
                        MenuItemDetailPageDemoView()
                    } label: {
                        VStack(alignment: .leading, spacing: 2) {
                            Text("Menu Item Detail Page")
                            Text("Inspired by Chipotle App — step-by-step builder")
                                .font(.caption)
                                .foregroundStyle(.secondary)
                        }
                    }
                }

                // Future component sections go here:
                // Section("Buttons") { ... }
                // Section("Cards") { ... }
            }
            .navigationTitle("CC SwiftUI Components")
        }
    }
}

// MARK: - Home Page 1 Demo


@available(iOS 17.0, *)
struct HomePage1DemoView: View {
    @State private var selectedTab = "home"

    var body: some View {
        CCHomePageView(
            header: HomePageSampleData.header,
            hero: HomePageSampleData.hero,
            promoTiles: HomePageSampleData.promoTiles,
            tabs: HomePageSampleData.tabs,
            selectedTabID: $selectedTab
        )
        .navigationTitle("Home Page 1")
        .navigationBarTitleDisplayMode(.inline)
    }
}

// MARK: - Home Page 2 Demo

@available(iOS 17.0, *)
struct HomePage2DemoView: View {
    @State private var selectedTab = "menu"

    var body: some View {
        CCHomePage2View(
            hero: HomePage2SampleData.hero,
            restaurant: HomePage2SampleData.restaurant,
            tabs: HomePage2SampleData.tabs,
            actions: HomePage2SampleData.actions,
            selectedTabID: $selectedTab
        )
        .navigationTitle("Home Page 2")
        .navigationBarTitleDisplayMode(.inline)
    }
}

// MARK: - Menu Category Page Demo

@available(iOS 17.0, *)
struct MenuCategoryPageDemoView: View {
    @State private var selectedTab = "menu"

    var body: some View {
        CCMenuCategoryView(
            categories: MenuCategorySampleData.categories,
            tabs: MenuCategorySampleData.tabs,
            selectedTabID: $selectedTab
        )
        .navigationTitle("Menu Category Page")
        .navigationBarTitleDisplayMode(.inline)
    }
}

// MARK: - Menu Item Page Demo

@available(iOS 17.0, *)
struct MenuItemPageDemoView: View {
    @Environment(\.dismiss) private var dismiss
    @State private var selectedItemID: String? = nil

    var body: some View {
        CCMenuItemPageView(
            config: CCMenuItemPageConfig(
                title: MenuItemPageSampleData.config.title,
                heroImage: MenuItemPageSampleData.config.heroImage,
                sectionHeader: MenuItemPageSampleData.config.sectionHeader,
                onBackTapped: { dismiss() },
                onNutritionTapped: MenuItemPageSampleData.config.onNutritionTapped,
                onAddToBagTapped: MenuItemPageSampleData.config.onAddToBagTapped
            ),
            items: MenuItemPageSampleData.items,
            selectedItemID: $selectedItemID
        )
    }
}

// MARK: - Menu Item Detail Page Demo

@available(iOS 17.0, *)
struct MenuItemDetailPageDemoView: View {
    @Environment(\.dismiss) private var dismiss
    @State private var selectedTabID = "protein"
    @State private var selectedItemID: String? = nil

    var body: some View {
        CCMenuItemDetailPageView(
            config: CCMenuItemDetailPageConfig(
                builderTitle: MenuItemDetailPageSampleData.config.builderTitle,
                onBackTapped: { dismiss() },
                onBuildSummaryTapped: MenuItemDetailPageSampleData.config.onBuildSummaryTapped,
                onAddToBagTapped: MenuItemDetailPageSampleData.config.onAddToBagTapped
            ),
            tabs: MenuItemDetailPageSampleData.tabs,
            items: MenuItemDetailPageSampleData.items,
            selectedTabID: $selectedTabID,
            selectedItemID: $selectedItemID
        )
    }
}

// MARK: - Preview

@available(iOS 17.0, *)
#Preview("Component Catalog") {
    CCComponentCatalogView()
}
