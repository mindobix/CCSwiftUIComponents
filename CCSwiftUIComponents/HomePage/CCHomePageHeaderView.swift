//
//  CCHomePageHeaderView.swift
//  CCSwiftUIComponents
//
//  Top header bar with profile icon, order method pill, and bag icon.
//

import SwiftUI

@available(iOS 17.0, *)
public struct CCHomePageHeaderView: View {
    let config: CCHomePageHeaderConfig
    let colors: CCHomePageColors

    public init(config: CCHomePageHeaderConfig, colors: CCHomePageColors = .default) {
        self.config = config
        self.colors = colors
    }

    public var body: some View {
        HStack {
            // Profile / Account icon
            Button(action: config.onProfileTapped) {
                Image(systemName: "person")
                    .font(.system(size: 22, weight: .light))
                    .foregroundStyle(colors.brown)
            }
            .accessibilityLabel("Account")
            .frame(width: 44, height: 44)

            Spacer()

            // Pickup or Delivery pill
            Button(action: config.onOrderMethodTapped) {
                Text(config.orderMethodTitle)
                    .font(.system(size: 12, weight: .semibold))
                    .tracking(1.5)
                    .foregroundStyle(colors.brown)
                    .padding(.horizontal, 12)
                    .padding(.vertical, 8)
                    .overlay(
                        RoundedRectangle(cornerRadius: 20)
                            .stroke(colors.brown, lineWidth: 1)
                    )
            }
            .accessibilityLabel("Choose pickup or delivery")

            Spacer()

            // Bag / Order icon
            Button(action: config.onBagTapped) {
                Image(systemName: "bag")
                    .font(.system(size: 22, weight: .light))
                    .foregroundStyle(colors.brown)
            }
            .accessibilityLabel("Your order")
            .frame(width: 44, height: 44)
        }
        .padding(.horizontal, 16)
    }
}
