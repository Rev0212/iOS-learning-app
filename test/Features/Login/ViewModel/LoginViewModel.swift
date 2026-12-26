//
//  LoginViewModel.swift
//  test
//
//  Created by Revanth A on 25/12/26.
//


import Observation

@Observable
final class LoginViewModel: Observable {
    
    private let service: LoginService
    private let onLoginSuccess: (User) -> Void
    
    init(service: LoginService, onLoginSuccess: @escaping (User) -> Void) {
        self.service = service
        self.onLoginSuccess = onLoginSuccess
    }
    
    var username: String = ""
    var password: String = ""
    
    private(set) var isLoading = false
    private(set) var errorMessage: String?
    
    
    func login() async {
        isLoading = true
        errorMessage = nil
        defer { isLoading = false }

        do {
            let user = try await service.login(username: username, password: password)
            onLoginSuccess(user)
        } catch NetworkError.badRequest {
            errorMessage = "Wrong username or password."
        } catch NetworkError.transport {
            errorMessage = "Check your internet connection."
        } catch {
            errorMessage = "Something went wrong. Please try again."
        }
    }
}
