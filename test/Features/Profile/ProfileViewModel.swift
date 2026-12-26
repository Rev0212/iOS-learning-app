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
    
    var errorMessage: String?
    
    var user: User? {
        session.user
    }
    
    init(session: Session){
        self.session = session
    }
    
    func logout() {
        do {
         try session.logOut()
        } catch {
            errorMessage = "Couldn't log out. Please try again."
            Logger.app.error("Logout failed: \(error.localizedDescription)")
        }
    }
    
}
