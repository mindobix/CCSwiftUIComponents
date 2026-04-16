//
//  CCHomePagePromoTileView.swift
//  CCSwiftUIComponents
//
//  Secondary promotional tile with image, primary text, and secondary text.
//

import SwiftUI

@available(iOS 17.0, *)
public struct CCHomePagePromoTileView: View {
    let tile: CCPromoTile
    let colors: CCHomePageColors

    public init(tile: CCPromoTile, colors: CCHomePageColors = .default) {
        self.tile = tile
        self.colors = colors
    }

    public var body: some View {
        Button(action: tile.onTapped) {
            VStack(spacing: 0) {
                // Image strip
                tile.image
                    .resizable()
                    .scaledToFill()
                    .frame(maxWidth: .infinity)
                    .frame(height: 160)
                    .clipped()

                // Text block
                VStack(spacing: 6) {
                    Text(tile.primaryText)
                        .font(.system(size: 15, weight: .bold))
                        .tracking(0.5)
                        .foregroundStyle(colors.brown)
                        .multilineTextAlignment(.center)

                    Text(tile.secondaryText)
                        .font(.system(size: 10, weight: .medium))
                        .tracking(0.5)
                        .foregroundStyle(colors.mutedText)
                }
                .padding(.vertical, 16)
                .padding(.horizontal, 16)
            }
            .background(.white)
            .clipShape(RoundedRectangle(cornerRadius: 12))
            .shadow(color: .black.opacity(0.08), radius: 16, x: 0, y: 4)
        }
        .accessibilityLabel("\(tile.primaryText). \(tile.secondaryText)")
    }
}
