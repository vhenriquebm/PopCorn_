import SwiftUI

struct PersonalInfoView: View {
    let profile: UserProfile

    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()

            ScrollView {
                VStack(spacing: 0) {
                    PersonalInfoRow(title: "Name", value: profile.name, systemImage: "person")
                    divider
                    PersonalInfoRow(title: "Email", value: profile.email, systemImage: "envelope")
                    divider
                    PersonalInfoRow(title: "Age", value: "\(profile.age)", systemImage: "birthday.cake")
                }
                .background(.white.opacity(0.08), in: RoundedRectangle(cornerRadius: 20, style: .continuous))
                .padding(.horizontal, 20)
                .padding(.top, 16)
            }
            .scrollIndicators(.hidden)
        }
        .navigationTitle("Personal Info")
        .navigationBarTitleDisplayMode(.inline)
    }

    private var divider: some View {
        Divider()
            .overlay(.white.opacity(0.1))
            .padding(.leading, 68)
    }
}

#Preview {
    NavigationStack {
        PersonalInfoView(profile: UserProfile(name: "Vitor Marinho", email: "vitor@example.com", age: 30))
    }
    .preferredColorScheme(.dark)
}
