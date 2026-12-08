import SwiftUI

struct PosterView: View {
    let movie: Movie

    var body: some View {
        AsyncImage(url: movie.posterURL) { phase in
            switch phase {
            case .success(let image):
                image.resizable().scaledToFill()
            case .failure:
                placeholder(systemImage: "film")
            default:
                placeholder(systemImage: nil)
            }
        }
        .frame(width: 130, height: 195)
        .clipShape(RoundedRectangle(cornerRadius: 8))
        .accessibilityLabel(movie.title)
    }

    private func placeholder(systemImage: String?) -> some View {
        ZStack {
            Color.gray.opacity(0.2)
            if let systemImage {
                Image(systemName: systemImage).foregroundStyle(.secondary)
            }
        }
    }
}
