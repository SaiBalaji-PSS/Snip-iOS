//
//  SignupView.swift
//  Snip
//
//  Created by Sai Balaji on 21/02/26.
//

import SwiftUI

struct SignupView: View {
    @Environment(Coordinator.self) var coordinator
    @State private var signUpViewModel: AuthViewModel  = AuthViewModel(service: EmailAuthService())
    
    var body: some View {
        ZStack{
            ProgressView()
                .opacity(self.signUpViewModel.isLoading ? 1 : 0)
            VStack(spacing:40){
                Text("ENTER YOUR DETAILS")
                    .font(.title3)
                    .fontWeight(.light)
                
                CustomTextField(placeHolderText: "Email Address", textContent: $signUpViewModel.email,isSecureField: false)
                CustomTextField(placeHolderText: "Username", textContent: $signUpViewModel.userName,isSecureField: false)
                CustomTextField(placeHolderText: "Password", textContent: $signUpViewModel.password,isSecureField: true)
                AuthButton(buttonTitle: "SIGN UP") {
                    Task{
                        await signUpViewModel.signUp()
                    }
                }
                HStack{
                    Text("Already have an account?")
                    Button("Sign Up"){
                        self.coordinator.pop()
                    }.foregroundStyle(.aka)
                }
                
                
            }.padding(.horizontal)
        }
         .navigationBarHidden(true)
         .alert("Info", isPresented: $signUpViewModel.isShowAlert) {
             Button("OK"){
                 if self.signUpViewModel.signUpResposne?.issuccess ?? false{
                     self.coordinator.pop()
                 }
             }
         } message: {
             Text(self.signUpViewModel.message ?? "")
         }

    }
}

#Preview {
    SignupView()
        .environment(Coordinator())
}
