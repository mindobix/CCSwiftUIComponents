//
//  CCHomePageHeroView.swift
//  CCSwiftUIComponents
//
//  Hero section with gradient background, overlaid text, and product image.
//

import SwiftUI

@available(iOS 17.0, *)
public struct CCHomePageHeroView: View {
    let hero: CCHeroPromo
    let colors: CCHomePageColors

    public init(hero: CCHeroPromo, colors: CCHomePageColors = .default) {
        self.hero = hero
        self.colors = colors
    }

    public var body: some View {
        ZStack {
            // White-to-beige gradient background
            LinearGradient(
                colors: [.white, colors.cream],
                startPoint: .top,
                endPoint: .bottom
            )

            // Text at top, product image below
            VStack(spacing: 8) {
                // Eyebrow text
                Text(hero.eyebrowText)
                    .font(.system(size: 12, weight: .medium))
                    .tracking(2)
                    .foregroundStyle(colors.red)

                // Headline lines
                VStack(spacing: 0) {
                    ForEach(hero.headlineLines, id: \.self) { line in
                        Text(line)
                            .font(.system(size: 36, weight: .black, design: .serif))
                            .foregroundStyle(colors.brown)
                            .lineSpacing(0)
                    }
                }

                // Product image — fills remaining space
                hero.image
                    .resizable()
                    .scaledToFit()
                    .foregroundStyle(Color.gray.opacity(0.3))
                    .frame(maxWidth: .infinity)
            }
            .multilineTextAlignment(.center)
            .padding(.top, 20)
        }
        .accessibilityElement(children: .combine)
        .accessibilityLabel("\(hero.eyebrowText). \(hero.headlineLines.joined(separator: " "))")
        .accessibilityAddTraits(.isImage)
    }
}
