//
//  CCHomePageView.swift
//  CCSwiftUIComponents
//
//  Main home page view composing header, hero image, promo tile carousel, and tab bar.
//

import SwiftUI

@available(iOS 17.0, *)
public struct CCHomePageView: View {
    let header: CCHomePageHeaderConfig
    let hero: CCHeroPromo
    let promoTiles: [CCPromoTile]
    let tabs: [CCHomePageTab]
    @Binding var selectedTabID: String
    let colors: CCHomePageColors

    @State private var currentTile: Int = 0

    public init(
        header: CCHomePageHeaderConfig,
        hero: CCHeroPromo,
        promoTiles: [CCPromoTile],
        tabs: [CCHomePageTab],
        selectedTabID: Binding<String>,
        colors: CCHomePageColors = .default
    ) {
        self.header = header
        self.hero = hero
        self.promoTiles = promoTiles
        self.tabs = tabs
        self._selectedTabID = selectedTabID
        self.colors = colors
    }

    public var body: some View {
        VStack(spacing: 0) {
            // Pinned header
            CCHomePageHeaderView(config: header, colors: colors)
                .padding(.top, 4)

            // Main content area: hero background with overlapping tile carousel
            GeometryReader { geometry in
                ZStack(alignment: .bottom) {
                    // Full hero with gradient background
                    CCHomePageHeroView(hero: hero, colors: colors)
                        .frame(width: geometry.size.width, height: geometry.size.height)

                    // Promo tile carousel overlapping the bottom of the hero
                    VStack(spacing: 12) {
                        if !promoTiles.isEmpty {
                            tileCarousel(containerWidth: geometry.size.width)
                        }

                        // Page indicator for tiles
                        if promoTiles.count > 1 {
                            tilePageIndicator
                                .accessibilityLabel("Card \(currentTile + 1) of \(promoTiles.count)")
                        }
                    }
                    .padding(.bottom, 12)
                }
            }

            // Pinned tab bar
            CCHomePageTabBar(tabs: tabs, selectedTabID: $selectedTabID, colors: colors)
        }
        .background(colors.cream)
    }

    // MARK: - Tile Carousel with Peek

    private func tileCarousel(containerWidth: CGFloat) -> some View {
        let cardWidth = containerWidth - 56 // 16 leading + 40 peek on trailing
        let cardSpacing: CGFloat = 12

        return ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: cardSpacing) {
                ForEach(Array(promoTiles.enumerated()), id: \.element.id) { index, tile in
                    CCHomePagePromoTileView(tile: tile, colors: colors)
                        .frame(width: cardWidth)
                }
            }
            .padding(.leading, 16)
            .padding(.trailing, 16)
            .scrollTargetLayout()
        }
        .scrollTargetBehavior(.viewAligned)
        .frame(height: 260)
    }

    // MARK: - Tile Page Indicator

    private var tilePageIndicator: some View {
        HStack(spacing: 8) {
            ForEach(0..<promoTiles.count, id: \.self) { index in
                if index == currentTile {
                    RoundedRectangle(cornerRadius: 3)
                        .fill(colors.red)
                        .frame(width: 16, height: 6)
                } else {
                    Circle()
                        .fill(Color.gray.opacity(0.4))
                        .frame(width: 6, height: 6)
                }
            }
        }
    }
}
