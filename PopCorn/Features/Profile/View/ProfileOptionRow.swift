import SwiftUI

/// A tappable row in the profile options list. Meant to be the label of a `NavigationLink`.
struct ProfileOptionRow: View {
    let destination: ProfileDestination

    var body: some View {
        HStack(spacing: 14) {
            Image(systemName: destination.systemImage)
                .font(.title3)
                .foregroundStyle(.indigo)
                .frame(width: 40, height: 40)
                .background(.indigo.opacity(0.15), in: RoundedRectangle(cornerRadius: 12, style: .continuous))

            Text(destination.title)
                .font(.headline)
                .foregroundStyle(.white)

            Spacer()

            Image(systemName: "chevron.right")
                .font(.footnote.weight(.semibold))
                .foregroundStyle(.white.opacity(0.4))
        }
        .padding(14)
        .background(.white.opacity(0.08), in: RoundedRectangle(cornerRadius: 18, style: .continuous))
        .contentShape(RoundedRectangle(cornerRadius: 18, style: .continuous))
    }
}

#Preview {
    ProfileOptionRow(destination: .personalInfo)
        .padding()
        .background(.black)
}
