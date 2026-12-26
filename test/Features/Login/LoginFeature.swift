//
//  LoginFeature.swift
//  test
//
//  Created by Revanth A on 25/12/26.
//

struct LoginFeature {

    let authClient: NetworkRequesting
    let tokenStore: TokenProviding
    let onLoginSuccess: (User) -> Void

    func makeLoginView() -> LoginView {
        LoginView(
            viewModel: LoginViewModel(
                service: LoginService(authClient: authClient, tokenStore: tokenStore),
                onLoginSuccess: onLoginSuccess
            )
        )
    }
}
