//
//  AppContainer.swift
//  test
//
//  Created by Revanth A on 25/12/26.
//

final class AppContainer {
    
    let session: Session
    
    private let environment: NetworkEnvironment
    private let tokenStore: AuthTokenProviding & TokenProviding
    
    private let storage: StorageManaging
    let cart: CartStore
    
    private lazy var authClient: NetworkRequesting = NetworkClient(
        env: environment,
        service: .auth,
        tokenProvider: tokenStore,
        authType: .unauthenticated
    )
    
    private lazy var mainAuthenticaltedClient: NetworkRequesting = NetworkClient(
        env: environment,
        service: .main,
        tokenProvider: tokenStore,
        authType: .authenticated
    )
    
    lazy var loginFeature = LoginFeature(
        authClient: authClient,
        tokenStore: tokenStore,
        onLoginSuccess: { [session] user in session.didLogIn(user: user) }
    )
    
    lazy var productFeature = ProductFeature(
        client: mainAuthenticaltedClient
    )
    
    lazy var profileFeature = ProfileFeature(
        session: session,
        cart: cart
    )
    
    lazy var productDetailFeature = ProductDetailFeature(
        client: mainAuthenticaltedClient,
        cart: cart
    )
    
    lazy var cartFeature = CartFeature(
        cart: cart
    )
    
    init(
        environment: NetworkEnvironment = .staging,
        tokenStore: AuthTokenProviding & TokenProviding = KeychainTokenStore(),
        storage: StorageManaging = UserDefaultsManager(),
        cart: CartStore = CartStore()
    ) {
        self.environment = environment
        self.tokenStore = tokenStore
        self.storage = storage
        self.session = Session(tokenStore: tokenStore, storage: storage)
        self.cart = cart
    }
}
