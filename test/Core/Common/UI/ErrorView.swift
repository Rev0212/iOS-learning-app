//
//  ErrorView.swift
//  test
//
//  Created by Revanth A on 26/12/26.
//

import SwiftUI

struct ErrorView: View {
    
    let retry: () async -> Void
    
    var body: some View {
        VStack{
            Text("Something Went Wrong")
            Button {
                Task {
                    await retry()
                }
            } label: {
                Text("Retry")
            }
        }
    }
}
