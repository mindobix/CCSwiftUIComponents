//
//  HomePageSampleData.swift
//  CCSwiftUIComponents
//
//  Sample data for previewing the Home Page component.
//

import SwiftUI

@available(iOS 17.0, *)
enum HomePageSampleData {

    static let header = CCHomePageHeaderConfig(
        orderMethodTitle: "PICKUP OR DELIVERY",
        onProfileTapped: { print("Profile tapped") },
        onOrderMethodTapped: { print("Order method tapped") },
        onBagTapped: { print("Bag tapped") }
    )

    static let hero = CCHeroPromo(
        eyebrowText: "LIMITED TIME ONLY",
        headlineLines: ["SPICY", "MANGO BOWL"],
        image: Image(systemName: "fork.knife.circle.fill")
    )

    static let promoTiles: [CCPromoTile] = [
        CCPromoTile(
            image: Image(systemName: "square.grid.3x3.fill"),
            primaryText: "ENJOY BUILD-YOUR-OWN\nWITH $10 OFF",
            secondaryText: "TAP FOR TERMS",
            onTapped: { print("Promo tile 1 tapped") }
        ),
        CCPromoTile(
            image: Image(systemName: "star.circle.fill"),
            primaryText: "EARN EXTRA REWARDS\nWITH EVERY ORDER",
            secondaryText: "TAP FOR TERMS",
            onTapped: { print("Promo tile 2 tapped") }
        ),
    ]

    static let tabs: [CCHomePageTab] = [
        CCHomePageTab(id: "home", title: "HOME"),
        CCHomePageTab(id: "menu", title: "MENU"),
        CCHomePageTab(id: "reorder", title: "REORDER"),
        CCHomePageTab(id: "rewards", title: "REWARDS"),
        CCHomePageTab(id: "scan", title: "SCAN"),
    ]
}
