//
//  AuthButton.swift
//  Snip
//
//  Created by Sai Balaji on 21/02/26.
//

import SwiftUI

struct AuthButton: View {
    let buttonTitle: String
    var btnClicked: () -> (Void)
 
    
    var body: some View {
        Button {
            btnClicked()
        } label: {
            Text(buttonTitle)
                .font(.title3)
                .fontWeight(.light)
                .foregroundStyle(.white)
                .padding()
                .frame(maxWidth: .infinity)
                .background(Color.aka)
        }

    }
}

#Preview {
    AuthButton(buttonTitle: "Login", btnClicked: {
        
    })
}
