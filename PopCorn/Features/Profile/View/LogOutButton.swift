import SwiftUI

/// Destructive "Log Out" row shown at the bottom of the profile.
struct LogOutButton: View {
    let action: () -> Void

    var body: some View {
        Button(role: .destructive, action: action) {
            HStack(spacing: 14) {
                Image(systemName: "rectangle.portrait.and.arrow.right")
                    .font(.title3)
                    .foregroundStyle(.red)
                    .frame(width: 40, height: 40)
                    .background(.red.opacity(0.15), in: RoundedRectangle(cornerRadius: 12, style: .continuous))

                Text("Log Out")
                    .font(.headline)
                    .foregroundStyle(.red)

                Spacer()
            }
            .padding(14)
            .background(.white.opacity(0.08), in: RoundedRectangle(cornerRadius: 18, style: .continuous))
            .contentShape(RoundedRectangle(cornerRadius: 18, style: .continuous))
        }
        .buttonStyle(.plain)
    }
}

#Preview {
    LogOutButton {}
        .padding()
        .background(.black)
}
