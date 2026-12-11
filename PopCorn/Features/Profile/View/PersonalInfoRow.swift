import SwiftUI

/// A label/value line inside the personal info card.
struct PersonalInfoRow: View {
    let title: String
    let value: String
    let systemImage: String

    var body: some View {
        HStack(spacing: 14) {
            Image(systemName: systemImage)
                .font(.title3)
                .foregroundStyle(.indigo)
                .frame(width: 40, height: 40)
                .background(.indigo.opacity(0.15), in: RoundedRectangle(cornerRadius: 12, style: .continuous))

            VStack(alignment: .leading, spacing: 2) {
                Text(title)
                    .font(.caption)
                    .foregroundStyle(.white.opacity(0.55))
                Text(value)
                    .font(.body.weight(.medium))
                    .foregroundStyle(.white)
            }

            Spacer(minLength: 0)
        }
        .padding(14)
        .accessibilityElement(children: .combine)
    }
}

#Preview {
    PersonalInfoRow(title: "Email", value: "vitor@example.com", systemImage: "envelope")
        .background(.black)
}
