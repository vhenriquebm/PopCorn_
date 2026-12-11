import SwiftUI

/// Avatar on the left, name on the right.
struct ProfileHeaderView: View {
    let name: String

    var body: some View {
        HStack(spacing: 16) {
            Image("profile")
                .resizable()
                .scaledToFill()
                .frame(width: 84, height: 84)
                .clipShape(Circle())
                .overlay(Circle().strokeBorder(.indigo, lineWidth: 2))
                .shadow(color: .indigo.opacity(0.35), radius: 12)
                .accessibilityHidden(true)

            Text(name)
                .font(.title.bold())
                .foregroundStyle(.white)
                .lineLimit(2)
                .minimumScaleFactor(0.8)

            Spacer(minLength: 0)
        }
        .padding(20)
        .background(
            LinearGradient(
                colors: [.indigo.opacity(0.35), .white.opacity(0.06)],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            ),
            in: RoundedRectangle(cornerRadius: 24, style: .continuous)
        )
        .accessibilityElement(children: .combine)
    }
}

#Preview {
    ProfileHeaderView(name: "Vitor Marinho")
        .padding()
        .background(.black)
}
