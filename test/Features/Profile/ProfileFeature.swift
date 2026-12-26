//
//  ProfileFeature.swift
//  test
//
//  Created by Revanth A on 27/12/26.
//

struct ProfileFeature {
    
    private let session: Session
    
    init(session: Session ) {
        self.session = session
    }
    
    func makeProfileView () -> ProfileView {
        ProfileView(
            viewModel: ProfileViewModel(
                session: session
            )
        )
        
    }
}
