//
//  CCHomePage2View.swift
//  CCSwiftUIComponents
//
//  Home Page 2 — Full-bleed hero with order-mode selector,
//  recommended restaurant card, dual CTAs, and icon tab bar.
//

import SwiftUI

@available(iOS 17.0, *)
public struct CCHomePage2View: View {
    let hero: CCHomePage2Hero
    let restaurant: CCRecommendedRestaurant
    let tabs: [CCHomePage2Tab]
    let actions: CCHomePage2Actions
    @Binding var selectedTabID: String
    let colors: CCHomePage2Colors

    @State private var orderMode: CCOrderMode = .pickup

    public init(
        hero: CCHomePage2Hero,
        restaurant: CCRecommendedRestaurant,
        tabs: [CCHomePage2Tab],
        actions: CCHomePage2Actions,
        selectedTabID: Binding<String>,
        colors: CCHomePage2Colors = .default
    ) {
        self.hero = hero
        self.restaurant = restaurant
        self.tabs = tabs
        self.actions = actions
        self._selectedTabID = selectedTabID
        self.colors = colors
    }

    public var body: some View {
        VStack(spacing: 0) {
            ScrollView(.vertical, showsIndicators: false) {
                VStack(spacing: 0) {
                    // Hero image with overlaid text
                    heroSection

                    // White card overlapping the hero via negative top padding
                    orderCard
                        .padding(.horizontal, 20)
                        .padding(.top, -40)

                    // Catering link
                    cateringLink
                        .padding(.top, 16)
                        .padding(.bottom, 20)
                }
            }

            // Pinned bottom tab bar
            CCHomePage2TabBar(
                tabs: tabs,
                selectedTabID: $selectedTabID,
                colors: colors
            )
        }
        .background(Color.white)
        .ignoresSafeArea(edges: .top)
    }

    // MARK: - Hero Section

    private var heroSection: some View {
        GeometryReader { geo in
            ZStack(alignment: .topLeading) {
                // Warm background with hero image on top
                LinearGradient(
                    colors: [Color(hex: 0xF5E6D3), Color(hex: 0xE8D5B8)],
                    startPoint: .top,
                    endPoint: .bottom
                )

                hero.image
                    .resizable()
                    .scaledToFill()
                    .frame(width: geo.size.width)
                    .frame(maxHeight: geo.size.width * 1.1)
                    .foregroundStyle(Color(hex: 0xC4A882).opacity(0.4))
                    .clipped()
                    .offset(y: geo.size.width * 0.15)

                // Overlay text — top left, below nav bar
                VStack(alignment: .leading, spacing: 4) {
                    Text(hero.eyebrowText)
                        .font(.system(size: 15, weight: .semibold))
                        .foregroundStyle(colors.brandRed)

                    Text(hero.headlineText)
                        .font(.system(size: 34, weight: .bold, design: .serif))
                        .tracking(-0.5)
                        .foregroundStyle(colors.brandRed)
                        .fixedSize(horizontal: false, vertical: true)
                }
                .padding(.leading, 20)
                .padding(.trailing, 40)
                .padding(.top, 110)
            }
        }
        .frame(height: UIScreen.main.bounds.width * 1.2)
        .accessibilityElement(children: .combine)
        .accessibilityLabel("\(hero.eyebrowText). \(hero.headlineText)")
        .accessibilityAddTraits(.isImage)
    }

    // MARK: - Order Card

    private var orderCard: some View {
        VStack(spacing: 0) {
            // Segmented control
            orderModeSelector
                .padding(.horizontal, 20)
                .padding(.top, 20)
                .padding(.bottom, 16)

            // Divider
            Rectangle()
                .fill(colors.lightGray)
                .frame(height: 1)
                .padding(.horizontal, 20)

            // Restaurant recommendation
            restaurantSection
                .padding(.horizontal, 20)
                .padding(.vertical, 16)

            // CTA buttons
            ctaButtons
                .padding(.horizontal, 20)
                .padding(.bottom, 20)
        }
        .background(Color(hex: 0xF5F0E8))
        .clipShape(RoundedRectangle(cornerRadius: 20))
        .shadow(color: .black.opacity(0.08), radius: 16, x: 0, y: -2)
    }

    // MARK: - Order Mode Selector

    private var orderModeSelector: some View {
        HStack(spacing: 0) {
            ForEach(CCOrderMode.allCases) { mode in
                let isSelected = mode == orderMode

                Button {
                    withAnimation(.easeInOut(duration: 0.25)) {
                        orderMode = mode
                    }
                } label: {
                    VStack(spacing: 6) {
                        Text(mode.rawValue)
                            .font(.system(size: 16, weight: isSelected ? .bold : .regular))
                            .foregroundStyle(isSelected ? colors.brandRed : colors.gray)

                        // Underline indicator
                        RoundedRectangle(cornerRadius: 1.5)
                            .fill(isSelected ? colors.brandRed : .clear)
                            .frame(width: 60, height: 3)
                    }
                    .frame(maxWidth: .infinity)
                    .frame(minHeight: 44)
                }
                .accessibilityAddTraits(isSelected ? [.isButton, .isSelected] : .isButton)
            }
        }
    }

    // MARK: - Restaurant Section

    private var restaurantSection: some View {
        HStack(alignment: .center, spacing: 12) {
            VStack(alignment: .leading, spacing: 6) {
                // Badge
                Text("Recommended for you")
                    .font(.system(size: 12, weight: .semibold))
                    .foregroundStyle(colors.badgeText)
                    .padding(.horizontal, 10)
                    .padding(.vertical, 6)
                    .background(colors.badgeBackground)
                    .clipShape(RoundedRectangle(cornerRadius: 6))

                // Restaurant name
                Text(restaurant.name)
                    .font(.system(size: 22, weight: .bold))
                    .foregroundStyle(colors.nearBlack)
                    .lineLimit(1)

                // Distance
                Text(restaurant.distance)
                    .font(.system(size: 14, weight: .regular))
                    .foregroundStyle(colors.gray)
            }

            Spacer(minLength: 0)

            // Restaurant icon
            if let icon = restaurant.icon {
                icon
                    .resizable()
                    .scaledToFit()
                    .frame(width: 56, height: 56)
                    .clipShape(Circle())
                    .overlay(Circle().stroke(colors.lightGray, lineWidth: 1))
            }
        }
        .accessibilityElement(children: .combine)
        .accessibilityLabel("Recommended for you, \(restaurant.name), \(restaurant.distance)")
    }

    // MARK: - CTA Buttons

    private var ctaButtons: some View {
        HStack(spacing: 12) {
            // Secondary — Change restaurant
            Button(action: actions.onChangeRestaurant) {
                Text("Change restaurant")
                    .font(.system(size: 14, weight: .semibold))
                    .foregroundStyle(colors.brandRed)
                    .frame(maxWidth: .infinity)
                    .frame(height: 48)
                    .background(Color(hex: 0xF5F0E8))
                    .overlay(
                        RoundedRectangle(cornerRadius: 24)
                            .stroke(colors.brandRed, lineWidth: 1.5)
                    )
                    .clipShape(RoundedRectangle(cornerRadius: 24))
            }
            .accessibilityLabel("Change restaurant")

            // Primary — Start order
            Button { actions.onStartOrder(orderMode) } label: {
                Text(orderMode == .pickup ? "Start pickup order" : "Start delivery order")
                    .font(.system(size: 14, weight: .semibold))
                    .foregroundStyle(.white)
                    .frame(maxWidth: .infinity)
                    .frame(height: 48)
                    .background(colors.brandRed)
                    .clipShape(RoundedRectangle(cornerRadius: 24))
            }
            .accessibilityLabel(orderMode == .pickup ? "Start pickup order" : "Start delivery order")
        }
    }

    // MARK: - Catering Link

    private var cateringLink: some View {
        HStack(spacing: 4) {
            Text("Feeding a group?")
                .font(.system(size: 14, weight: .regular))
                .foregroundStyle(colors.nearBlack)

            Button(action: actions.onCateringTapped) {
                Text("Start a catering order")
                    .font(.system(size: 14, weight: .semibold))
                    .foregroundStyle(colors.brandRed)
            }
        }
        .frame(maxWidth: .infinity)
        .frame(minHeight: 44)
    }
}

// MARK: - Tab Bar

@available(iOS 17.0, *)
public struct CCHomePage2TabBar: View {
    let tabs: [CCHomePage2Tab]
    @Binding var selectedTabID: String
    let colors: CCHomePage2Colors

    public init(
        tabs: [CCHomePage2Tab],
        selectedTabID: Binding<String>,
        colors: CCHomePage2Colors = .default
    ) {
        self.tabs = tabs
        self._selectedTabID = selectedTabID
        self.colors = colors
    }

    public var body: some View {
        VStack(spacing: 0) {
            Rectangle()
                .fill(colors.divider)
                .frame(height: 1)

            HStack(spacing: 0) {
                ForEach(tabs) { tab in
                    let isActive = tab.id == selectedTabID

                    Button {
                        withAnimation(.easeInOut(duration: 0.2)) {
                            selectedTabID = tab.id
                        }
                    } label: {
                        VStack(spacing: 2) {
                            Image(systemName: tab.systemIcon)
                                .font(.system(size: 18))
                                .foregroundStyle(isActive ? colors.brandRed : colors.nearBlack)
                                .frame(height: 24)

                            Text(tab.title)
                                .font(.system(size: 10, weight: .medium))
                                .foregroundStyle(isActive ? colors.brandRed : colors.nearBlack)
                                .lineLimit(1)
                                .minimumScaleFactor(0.8)
                        }
                        .frame(maxWidth: .infinity)
                        .frame(minHeight: 44)
                    }
                    .accessibilityAddTraits(isActive ? [.isButton, .isSelected] : .isButton)
                }
            }
            .padding(.top, 6)
            .padding(.bottom, 4)
            .background(.white)
        }
    }
}
