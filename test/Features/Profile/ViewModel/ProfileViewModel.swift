//
//  ProfileViewModel.swift
//  test
//
//  Created by Revanth A on 27/12/26.
//

import Observation
import Foundation
import os

@Observable
final class ProfileViewModel {
    
    private let session: Session
    private let cart: CartStore
    
    var errorMessage: String?
    
    var user: User? {
        session.user
    }
    
    init(session: Session, cart: CartStore){
        self.session = session
        self.cart = cart
    }
    
    func logout() {
        do {
         try session.logOut()
         cart.clear()
        } catch {
            errorMessage = "Couldn't log out. Please try again."
            Logger.app.error("Logout failed: \(error.localizedDescription)")
        }
    }
    
}
