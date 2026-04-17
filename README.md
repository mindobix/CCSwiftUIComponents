# CCSwiftUIComponents

A SwiftUI component library for building food-ordering and menu-browsing app UIs. Distributed as an iOS framework and accompanied by a demo app (`CCSwiftUIDemo`) that lets you explore every component interactively.

## Requirements

- iOS 17.0+
- Swift 5.0+
- Xcode 15+

## Project Structure

```
CCSwiftUIComponents/          # Framework target
│
├── Catalog/
│   └── CCComponentCatalogView        # Browsable catalog of all components
│
├── HomePage/                         # Home page components
│   ├── CCHomePageView                # Root home page view
│   ├── CCHomePageHeaderView          # Top navigation header
│   ├── CCHomePageHeroView            # Hero image banner
│   ├── CCHomePagePromoTileView       # Horizontal promo tile carousel
│   ├── CCHomePageTabBar              # Bottom tab bar
│   └── CCHomePageModels              # Data models
│
├── HomePage2/                        # Alternate home page layout
│   ├── CCHomePage2View
│   └── CCHomePage2Models
│
├── MenuCategoryPage/                 # Menu browsing screen
│   ├── CCMenuCategoryView            # Scrollable category list with Group Order row
│   ├── CCMenuCategoryRowView         # Individual category row
│   ├── CCMenuBadgePillView           # Badge/pill label component
│   └── CCMenuCategoryModels
│
├── MenuItemPage/                     # Ingredient selection screen
│   ├── CCMenuItemPageView            # "Build Your ___" screen
│   ├── CCMenuItemRowView             # Individual item row
│   └── CCMenuItemPageModels
│
└── MenuItemDetailPage/               # Multi-step item detail screen
    ├── CCMenuItemDetailPageView      # "Build Your Own" detail view
    ├── CCMenuItemDetailRowView       # Detail row component
    └── CCMenuItemDetailPageModels

CCSwiftUIDemo/                        # Demo app target
├── CCDemoApp.swift                   # App entry point
└── Assets.xcassets
```

## Getting Started

### Using the Component Catalog

The fastest way to browse all components is to run the `CCSwiftUIDemo` scheme and navigate the built-in catalog:

```swift
import CCSwiftUIComponents

// Embed in any SwiftUI app to see all components
CCComponentCatalogView()
```

### Using Individual Components

```swift
import CCSwiftUIComponents

// Home page
CCHomePageView(model: CCHomePageModels(...))

// Menu category browser
CCMenuCategoryView(model: CCMenuCategoryModels(...))

// Menu item selection
CCMenuItemPageView(model: CCMenuItemPageModels(...))

// Multi-step item detail
CCMenuItemDetailPageView(model: CCMenuItemDetailPageModels(...))
```

## Targets

| Target | Type | Bundle ID |
|--------|------|-----------|
| `CCSwiftUIComponents` | Framework | `com.mindobix.CCSwiftUIComponents` |
| `CCSwiftUIDemo` | App | `com.ccswiftuicomponents.swiftuidemo` |

## License

Copyright © 2026 Ganesh Subramanian. All rights reserved.
