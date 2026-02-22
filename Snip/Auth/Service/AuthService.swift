//
//  AuthService.swift
//  Snip
//
//  Created by Sai Balaji on 22/02/26.
//

import Foundation

protocol AuthProtocol{
    func login(email: String,password: String) async throws -> AuthModel.LoginResponse
    func signUp(email: String,password: String,userName: String) async throws -> AuthModel.SignupResponse
}


class EmailAuthService: AuthProtocol{
    var networkService = NetworkManager()
    
    func login(email: String, password: String) async throws -> AuthModel.LoginResponse {
        let loginResponse: AuthModel.LoginResponse =   try await  networkService.fetch(endPoint: .login, method: .POST, body: AuthModel.LoginRequest(email: email, password: password))
        return loginResponse
    }
    func signUp(email: String, password: String,userName: String) async throws -> AuthModel.SignupResponse {
        let signUpResponse: AuthModel.SignupResponse = try await networkService.fetch(endPoint: .signup, method: .POST, body: AuthModel.SignUpRequest(email: email, password: password, userName: userName))
        return signUpResponse
    }
}

//TODO ADD MOCK AUTH SERVICE TO UNIT TEST THE VIEW MODEL
