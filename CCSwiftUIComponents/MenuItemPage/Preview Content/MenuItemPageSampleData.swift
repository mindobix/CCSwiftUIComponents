//
//  MenuItemPageSampleData.swift
//  CCSwiftUIComponents
//
//  Static sample data for Menu Item Page previews and demos.
//  Replace Image(systemName:) with named asset images (e.g. ingredient_chicken)
//  and wire prices/calories to the real menu API response in production.
//

import SwiftUI

@available(iOS 17.0, *)
enum MenuItemPageSampleData {

    static let config = CCMenuItemPageConfig(
        eyebrow: "Build Your",
        title: "BURRITO",
        heroImage: Image(systemName: "cylinder.fill"),
        sectionHeader: "PROTEIN OR VEGGIE",
        onBackTapped: { print("Back tapped") },
        onNutritionTapped: { print("Nutrition tapped") },
        onAddToBagTapped: { item in print("Add to bag: \(item.name)") }
    )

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
            price: 8.60,
            calories: 145
        ),
        CCMenuItem(
            id: "fajita_veggies",
            image: Image(systemName: "carrot.fill"),
            name: "FAJITA VEGGIES",
            price: 7.85,
            calories: 20
        ),
    ]
}
