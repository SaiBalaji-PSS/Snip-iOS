//
//  AppState.swift
//  Snip
//
//  Created by Sai Balaji on 21/02/26.
//

import Foundation

@Observable
class AppState{
    var isAuthenticated: Bool = false
    
}

//Test class move
class AuthManager{
    var token: String?
}
