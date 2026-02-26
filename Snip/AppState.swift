//
//  AppState.swift
//  Snip
//
//  Created by Sai Balaji on 21/02/26.
//

import Foundation

@Observable
class AppState{
    var isAuthenticated: Bool = UserDefaults.standard.string(forKey: "TOKEN") != nil
    
}

//Test class move
class AuthUtility{
    static var shared = AuthUtility()
    private init(){}
    
    func refreshAccessToken(refreshToken: String)async throws{
        let exp = UserDefaults.standard.integer(forKey: "EXP")
        let expiryDate = Date(timeIntervalSince1970: TimeInterval(exp))

        if Date() < expiryDate && exp != 0 {
            print("Token NOT expired")
            return
        }
        
        print("Token expired")
        let refreshTokenResponse: RefreshTokenModel.RefreshTokenResponse = try await NetworkManager().fetch(endPoint: .refreshAccessToken, method: .POST, body: RefreshTokenModel.RefreshTokenRequest(refreshToken: refreshToken))
        UserDefaults.standard.set(refreshTokenResponse.accessToken ?? "", forKey: "TOKEN")
    }
}
