//
//  ProfileView.swift
//  test
//
//  Created by Revanth A on 27/12/26.
//

import SwiftUI

struct ProfileView: View {

    @State private var viewModel: ProfileViewModel
    @State private var showsLogoutConfirmation = false

    init(viewModel: ProfileViewModel) {
        self.viewModel = viewModel
    }

    var body: some View {
        List {
            Section {
                ProfileHeader(user: viewModel.user)
            }
            .listRowBackground(Color.clear)

            Section("About") {
                LabeledContent("Version", value: appVersion)
            }

            Section {
                logoutButton
            }
        }
        .navigationTitle("Profile")
        .navigationBarTitleDisplayMode(.inline)
        .alert("Couldn't log out", isPresented: showsError) {
            Button("OK") {}
        } message: {
            Text(viewModel.errorMessage ?? "")
        }
    }

    private var logoutButton: some View {
        Button(role: .destructive) {
            showsLogoutConfirmation = true
        } label: {
            Label("Log out", systemImage: "rectangle.portrait.and.arrow.right")
                .foregroundStyle(.red)
        }
        .confirmationDialog(
            "Log out of your account?",
            isPresented: $showsLogoutConfirmation,
            titleVisibility: .visible
        ) {
            Button("Log out", role: .destructive) {
                viewModel.logout()
            }
        }
    }

    private var showsError: Binding<Bool> {
        Binding(
            get: { viewModel.errorMessage != nil },
            set: { if !$0 { viewModel.errorMessage = nil } }
        )
    }

    private var appVersion: String {
        Bundle.main.object(forInfoDictionaryKey: "CFBundleShortVersionString") as? String ?? "-"
    }
}

private struct ProfileHeader: View {

    let user: User?

    private var name: String { user?.username ?? "Guest" }

    var body: some View {
        VStack(spacing: 16) {
            Text(name.prefix(1).uppercased())
                .font(.system(size: 40, weight: .semibold, design: .rounded))
                .foregroundStyle(.white)
                .frame(width: 96, height: 96)
                .background(Color.accentColor.gradient, in: .circle)
                .accessibilityHidden(true)

            VStack(spacing: 4) {
                Text(name)
                    .font(.title2.weight(.semibold))

                if let email = user?.email {
                    Text(email)
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                }
            }
            .multilineTextAlignment(.center)
        }
        .frame(maxWidth: .infinity)
    }
}
