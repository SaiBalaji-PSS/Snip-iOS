//
//  LoginView.swift
//  Snip
//
//  Created by Sai Balaji on 21/02/26.
//

import SwiftUI

struct LoginView: View {
    @Environment(Coordinator.self) var coordinator: Coordinator
    @State var email: String = ""
    @State var password: String = ""
    
    
    var body: some View {
        VStack(spacing:40){
            Text("ENTER YOUR MEMBER CREDENTIALS")
                .font(.title3)
                .fontWeight(.light)
            
            CustomTextField(placeHolderText: "Email Address", textContent: $email,isSecureField: false)
            CustomTextField(placeHolderText: "Password", textContent: $password,isSecureField: true)
            AuthButton(buttonTitle: "LOG IN") {
               
            }
            HStack{
                Text("You don't have an account yet?")
                Button("Join now!"){
                    self.coordinator.push(screen: .signUp)
                }.foregroundStyle(.aka)
            }
            
            
        }.padding(.horizontal)
    }
}

#Preview {
    LoginView()
        .environment(Coordinator())
}
