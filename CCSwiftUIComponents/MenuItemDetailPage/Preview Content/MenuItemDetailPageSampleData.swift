//
//  MenuItemDetailPageSampleData.swift
//  CCSwiftUIComponents
//
//  Static sample data for Menu Item Detail Page previews and demos.
//  Drive items, tabs, prices, and calories from the menu API in production.
//

import SwiftUI

@available(iOS 17.0, *)
enum MenuItemDetailPageSampleData {

    static let config = CCMenuItemDetailPageConfig(
        builderTitle: "BURRITO",
        onBackTapped: { print("Back tapped") },
        onBuildSummaryTapped: { print("Build summary tapped") },
        onAddToBagTapped: { item in
            if let item { print("Add to bag: \(item.name)") }
            else { print("Add to bag (no selection)") }
        }
    )

    static let tabs: [CCMenuBuilderTab] = [
        CCMenuBuilderTab(id: "protein",   title: "PROTEIN OR VEGGIE"),
        CCMenuBuilderTab(id: "rice",      title: "RICE"),
        CCMenuBuilderTab(id: "beans",     title: "BEANS"),
        CCMenuBuilderTab(id: "topthings", title: "TOP THINGS"),
        CCMenuBuilderTab(id: "salsa",     title: "SALSA"),
        CCMenuBuilderTab(id: "extras",    title: "EXTRAS"),
    ]

    // Reuses CCMenuItem from CCMenuItemPageModels
    static let items: [CCMenuItem] = [
        CCMenuItem(
            id: "chicken_al_pastor",
            image: Image(systemName: "flame.fill"),
            name: "CHICKEN AL PASTOR",
            badge: "LIMITED TIME",
            tagline: "Where Fire Meets Flavor",
            price: 9.20,
            calories: 200
        ),
        CCMenuItem(
            id: "chicken",
            image: Image(systemName: "bird.fill"),
            name: "CHICKEN",
            price: 8.60,
            calories: 180
        ),
        CCMenuItem(
            id: "steak",
            image: Image(systemName: "bolt.fill"),
            name: "STEAK",
            price: 10.35,
            calories: 150
        ),
        CCMenuItem(
            id: "beef_barbacoa",
            image: Image(systemName: "pawprint.fill"),
            name: "BEEF BARBACOA",
            price: 10.35,
            calories: 170
        ),
        CCMenuItem(
            id: "carnitas",
            image: Image(systemName: "fork.knife"),
            name: "CARNITAS",
            price: 9.35,
            calories: 210
        ),
        CCMenuItem(
            id: "sofritas",
            image: Image(systemName: "leaf.fill"),
            name: "SOFRITAS",
            tagline: "Plant-Based Protein",
            price: 8.60,
            calories: 150
        ),
        CCMenuItem(
            id: "veggie",
            image: Image(systemName: "carrot.fill"),
            name: "VEGGIE",
            price: 8.60,
            calories: 0
        ),
    ]
}
