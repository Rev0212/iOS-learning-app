//
//  LoginView.swift
//  test
//
//  Created by Revanth A on 25/12/26.
//

import SwiftUI

struct LoginView: View {

    @State private var viewModel: LoginViewModel

    init(viewModel: LoginViewModel) {
        _viewModel = State(initialValue: viewModel)
    }

    var body: some View {
        VStack(spacing: 16) {
            Text("Welcome back")
                .font(.largeTitle.bold())
                .padding(.bottom, 16)

            TextField("Username", text: $viewModel.username)
                .textContentType(.username)
                .textInputAutocapitalization(.never)
                .autocorrectionDisabled()

            SecureField("Password", text: $viewModel.password)
                .textContentType(.password)

            if let errorMessage = viewModel.errorMessage {
                Text(errorMessage)
                    .font(.footnote)
                    .foregroundStyle(.red)
            }

            loginButton
        }
        .textFieldStyle(.roundedBorder)
        .disabled(viewModel.isLoading)
        .padding(24)
    }

    private var loginButton: some View {
        Button {
            Task { await viewModel.login() }
        } label: {
            Group {
                if viewModel.isLoading {
                    ProgressView()
                } else {
                    Text("Log in")
                }
            }
            .frame(maxWidth: .infinity)
        }
        .buttonStyle(.borderedProminent)
        .controlSize(.large)
        .disabled(viewModel.username.isEmpty || viewModel.password.isEmpty)
    }
}

#Preview {
    let tokenStore = KeychainTokenStore()
    let authClient = NetworkClient(
        env: .staging,
        service: .auth,
        tokenProvider: tokenStore,
        authType: .unauthenticated
    )

    LoginView(
        viewModel: LoginViewModel(
            service: LoginService(authClient: authClient, tokenStore: tokenStore),
            onLoginSuccess: { _ in }
        )
    )
}
