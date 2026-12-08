//
//  FeaturedHeaderView.swift
//  PopCorn
//

import SwiftUI

struct FeaturedHeaderView: View {
    let movie: Movie

    var body: some View {
        // The clear base takes the screen width at the poster's 2:3 ratio, so the image
        // is sized by the container and can't push the layout wider than the screen.
        Color.clear
            .aspectRatio(2 / 3, contentMode: .fit)
            .overlay {
                AsyncImage(url: movie.largePosterURL) { phase in
                    switch phase {
                    case .success(let image):
                        image.resizable().scaledToFill()
                    default:
                        Color.gray.opacity(0.2)
                    }
                }
            }
            .clipped()
            .overlay(alignment: .bottom) {
                VStack(spacing: 8) {
                    Text(movie.title)
                        .font(.largeTitle.bold())
                        .multilineTextAlignment(.center)
                        .lineLimit(2)
                    Label(String(format: "%.1f", movie.voteAverage), systemImage: "star.fill")
                        .font(.subheadline.weight(.semibold))
                        .foregroundStyle(.yellow)
                    Text(movie.overview)
                        .font(.footnote)
                        .foregroundStyle(.white.opacity(0.8))
                        .lineLimit(3)
                        .multilineTextAlignment(.center)
                }
                .foregroundStyle(.white)
                .padding(.horizontal, 20)
                .padding(.bottom, 20)
                .frame(maxWidth: .infinity)
                .background(
                    LinearGradient(
                        colors: [.clear, .black.opacity(0.9), .black],
                        startPoint: .top,
                        endPoint: .bottom
                    )
                )
            }
    }
}
