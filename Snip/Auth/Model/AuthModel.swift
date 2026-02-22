//
//  AuthModel.swift
//  Snip
//
//  Created by Sai Balaji on 22/02/26.
//

import Foundation

enum AuthModel{
    struct LoginRequest: Codable{
        let email: String
        let password: String
    }
    struct LoginResponse: Codable {
        let issuccess: Bool?
        let message, token: String?
    }

    // MARK: - Welcome
    struct SignUpRequest: Codable {
        let email, password, userName: String?

        enum CodingKeys: String, CodingKey {
            case email, password
            case userName = "user_name"
        }
    }
    struct SignupResponse: Codable {
        let issuccess: Bool?
        let message: String?
    }
}


