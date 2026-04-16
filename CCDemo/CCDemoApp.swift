//
//  CCDemoApp.swift
//  CCDemo
//
//  Demo app for browsing CCSwiftUIComponents.
//

import SwiftUI
import CCSwiftUIComponents

@main
struct CCDemoApp: App {
    var body: some Scene {
        WindowGroup {
            CCComponentCatalogView()
        }
    }
}
