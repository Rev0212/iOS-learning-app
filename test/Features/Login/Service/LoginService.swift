//
//  LoginService.swift
//  test
//
//  Created by Revanth A on 25/12/26.
//

struct LoginService {
    private let authClient: NetworkRequesting
    private let tokenStore: TokenProviding
    
    init(authClient: NetworkRequesting, tokenStore: TokenProviding) {
        self.authClient = authClient
        self.tokenStore = tokenStore
        
    }
    
    func login(username: String, password: String) async throws -> User {
        
        let loginRequest = LoginRequest(username: username, password: password)
        
        let res = try await authClient.post(endpoint: Endpoints.login, body: loginRequest, headers: [:], responseType: LoginResponse.self)
        
        try tokenStore.saveToken(res.accessToken)
        
        return User(username: res.username, email: res.email)
        
    }
    
}

extension LoginService {
    enum Endpoints {
        static let login = Endpoint(path: "/auth/login")
    }
}
