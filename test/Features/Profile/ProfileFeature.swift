//
//  ProfileFeature.swift
//  test
//
//  Created by Revanth A on 27/12/26.
//

struct ProfileFeature {
    
    private let session: Session
    private let cart: CartStore
    
    init(session: Session, cart: CartStore) {
        self.session = session
        self.cart = cart
    }
    
    func makeProfileView () -> ProfileView {
        ProfileView(
            viewModel: ProfileViewModel(
                session: session,
                cart: cart
            )
        )
        
    }
}
