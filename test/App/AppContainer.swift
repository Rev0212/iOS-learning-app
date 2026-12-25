//
//  AppContainer.swift
//  test
//
//  Created by Revanth A on 25/12/26.
//

final class AppContainer {
    
    private let environment: NetworkEnvironment
    private let tokenProvider: AuthTokenProviding
    
    private lazy var mainUnAuthenticatedClient: NetworkRequesting = NetworkClient(
        env: environment,
        service: .main,
        tokenProvider: tokenProvider,
        authType: .unauthenticated
    )
    
    private lazy var mainAuthenticaltedClient: NetworkRequesting = NetworkClient(
        env: environment,
        service: .main,
        tokenProvider: tokenProvider,
        authType: .authenticated
    )
    
    init(
        environment: NetworkEnvironment = .staging,
        tokenProvider: AuthTokenProviding = KeychainTokenStore()
    ) {
        self.environment = environment
        self.tokenProvider = tokenProvider
    }
    
}
