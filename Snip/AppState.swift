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
class AuthManager{
    var token: String?
}
