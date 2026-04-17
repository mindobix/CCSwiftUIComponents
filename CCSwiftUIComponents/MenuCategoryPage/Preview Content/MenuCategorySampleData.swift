//
//  MenuCategorySampleData.swift
//  CCSwiftUIComponents
//
//  Static sample data for Menu Category Page previews and demos.
//  Replace Image(systemName:) entries with named asset images (menu_byo,
//  menu_burrito, etc.) once assets are delivered from design.
//

import SwiftUI

enum MenuCategorySampleData {

    static let categories: [CCMenuCategory] = [
        CCMenuCategory(
            id: "byo",
            image: Image(systemName: "tray.2.fill"),
            title: "BUILD-YOUR-OWN",
            subtitle: "Serves 4-6 people",
            badge: .digitalOnly
        ),
        CCMenuCategory(
            id: "burrito",
            image: Image(systemName: "cylinder.fill"),
            title: "BURRITO"
        ),
        CCMenuCategory(
            id: "bowl",
            image: Image(systemName: "bowl.fill"),
            title: "BURRITO BOWL"
        ),
        CCMenuCategory(
            id: "high_protein",
            image: Image(systemName: "figure.strengthtraining.traditional"),
            title: "HIGH PROTEIN MENU",
            badge: .new
        ),
        CCMenuCategory(
            id: "quesadilla",
            image: Image(systemName: "square.split.diagonal"),
            title: "QUESADILLA",
            badge: .digitalOnly
        ),
        CCMenuCategory(
            id: "salad",
            image: Image(systemName: "leaf.fill"),
            title: "SALAD"
        ),
    ]

    static let tabs: [CCMenuCategoryTab] = [
        CCMenuCategoryTab(id: "home",    title: "HOME"),
        CCMenuCategoryTab(id: "menu",    title: "MENU"),
        CCMenuCategoryTab(id: "reorder", title: "REORDER"),
        CCMenuCategoryTab(id: "rewards", title: "REWARDS"),
        CCMenuCategoryTab(id: "scan",    title: "SCAN"),
    ]
}
