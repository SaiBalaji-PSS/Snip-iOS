//
//  SignupView.swift
//  Snip
//
//  Created by Sai Balaji on 21/02/26.
//

import SwiftUI

struct SignupView: View {
    @Environment(Coordinator.self) var coordinator
    @State var email: String = ""
    @State var password: String = ""
    @State var userName: String = ""
    
    var body: some View {
        VStack(spacing:40){
            Text("ENTER YOUR DETAILS")
                .font(.title3)
                .fontWeight(.light)
            
            CustomTextField(placeHolderText: "Email Address", textContent: $email,isSecureField: false)
            CustomTextField(placeHolderText: "Username", textContent: $email,isSecureField: false)
            CustomTextField(placeHolderText: "Password", textContent: $password,isSecureField: true)
            AuthButton(buttonTitle: "LOG IN") {
                
            }
            HStack{
                Text("Already have an account?")
                Button("Sign Up"){
                    self.coordinator.pop()
                }.foregroundStyle(.aka)
            }
            
            
        }.padding(.horizontal)
         .navigationBarHidden(true)
    }
}

#Preview {
    SignupView()
        .environment(Coordinator())
}
