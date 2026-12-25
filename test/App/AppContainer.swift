//
//  AppContainer.swift
//  test
//
//  Created by Revanth A on 25/12/26.
//

final class AppContainer {
    
    private let environment: NetworkEnvironment
    private let tokenProvider: AuthTokenProviding
    
    private lazy var userClient: NetworkRequesting = NetworkClient(
        env: environment,
        service: .mainModule,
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
