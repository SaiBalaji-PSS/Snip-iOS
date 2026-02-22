//
//  LoginView.swift
//  Snip
//
//  Created by Sai Balaji on 21/02/26.
//

import SwiftUI

struct LoginView: View {
    @Environment(Coordinator.self) var coordinator: Coordinator
    @Environment(AppState.self) var appState: AppState
    
    @State var loginViewModel: AuthViewModel = AuthViewModel(service: EmailAuthService())
    
    
    var body: some View {
        VStack(spacing:40){
            Text("ENTER YOUR MEMBER CREDENTIALS")
                .font(.title3)
                .fontWeight(.light)
            
            CustomTextField(placeHolderText: "Email Address", textContent: $loginViewModel.email,isSecureField: false)
            CustomTextField(placeHolderText: "Password", textContent: $loginViewModel.password,isSecureField: true)
            
            AuthButton(buttonTitle: "LOG IN") {
                Task{
                    await self.loginViewModel.login()
                    if self.loginViewModel.loginResponse?.issuccess ?? false{
                        //navigate to main tab
                        self.appState.isAuthenticated = true
                    }
                }
            }
            HStack{
                Text("You don't have an account yet?")
                Button("Join now!"){
                    self.coordinator.push(screen: .signUp)
                }.foregroundStyle(.aka)
            }
            
            
        }.padding(.horizontal)
            .alert("Info", isPresented: self.$loginViewModel.isShowAlert) {
                Button("OK"){
                   
                }
            } message: {
                Text(self.loginViewModel.message ?? "")
            }

    }
}

#Preview {
    LoginView()
        .environment(Coordinator())
        .environment(AppState())
}
