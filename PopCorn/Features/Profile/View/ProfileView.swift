import SwiftUI

struct ProfileView: View {
    let viewModel: ProfileViewModel
    let onLogOut: () -> Void

    @State private var isConfirmingLogOut = false

    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()

            ScrollView {
                VStack(spacing: 24) {
                    ProfileHeaderView(name: viewModel.profile.name)

                    VStack(spacing: 12) {
                        ForEach(ProfileDestination.allCases, id: \.self) { destination in
                            NavigationLink(value: destination) {
                                ProfileOptionRow(destination: destination)
                            }
                            .buttonStyle(.plain)
                        }
                    }

                    LogOutButton { isConfirmingLogOut = true }
                }
                .padding(.horizontal, 20)
                .padding(.top, 16)
            }
            .scrollIndicators(.hidden)
        }
        .navigationTitle("Profile")
        .navigationBarTitleDisplayMode(.inline)
        // An alert is shown centered on screen, unlike a confirmation dialog, which slides up from the bottom.
        .alert("Log out of PopCorn?", isPresented: $isConfirmingLogOut) {
            Button("Cancel", role: .cancel) {}
            Button("Log Out", role: .destructive, action: onLogOut)
        } message: {
            Text("You will need to sign in again to use your account.")
        }
    }
}

#Preview {
    NavigationStack {
        ProfileView(viewModel: ProfileViewModel(), onLogOut: {})
    }
    .preferredColorScheme(.dark)
}
