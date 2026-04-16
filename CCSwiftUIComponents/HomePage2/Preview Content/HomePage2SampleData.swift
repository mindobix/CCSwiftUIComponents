//
//  HomePage2SampleData.swift
//  CCSwiftUIComponents
//
//  Sample data for previewing Home Page 2.
//

import SwiftUI

@available(iOS 17.0, *)
enum HomePage2SampleData {

    static let hero = CCHomePage2Hero(
        eyebrowText: "Welcome",
        headlineText: "Join the Jalapeño\nRanch Club",
        image: Image(systemName: "fork.knife.circle.fill")
    )

    static let restaurant = CCRecommendedRestaurant(
        name: "Voice of America",
        distance: "4.11 miles away",
        icon: Image(systemName: "building.2.crop.circle.fill")
    )

    static let actions = CCHomePage2Actions(
        onChangeRestaurant: { print("Change restaurant tapped") },
        onStartOrder: { mode in print("Start \(mode.rawValue) order tapped") },
        onCateringTapped: { print("Catering tapped") }
    )

    static let tabs: [CCHomePage2Tab] = [
        CCHomePage2Tab(id: "menu", title: "Menu", systemIcon: "fork.knife"),
        CCHomePage2Tab(id: "rewards", title: "Rewards", systemIcon: "gift"),
        CCHomePage2Tab(id: "scan", title: "Scan", systemIcon: "qrcode.viewfinder"),
        CCHomePage2Tab(id: "foryou", title: "For You", systemIcon: "person"),
        CCHomePage2Tab(id: "order", title: "Your Order", systemIcon: "bag"),
    ]
}
