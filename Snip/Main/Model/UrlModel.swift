//
//  UrlModel.swift
//  Snip
//
//  Created by Sai Balaji on 23/02/26.
//

import Foundation

enum AllUrlModel{
    struct EmptyBody: Codable{
        
    }
    struct AllUrlResponse: Codable {
        let issucess: Bool?
        let message: String?
        let urls: [URLElement]?
    }

    struct URLElement: Codable {
        let uId = UUID()
        let id: Int?
        let url: String?
        let shortCode: String?
        let clickCount: Int?
        let userID, createdAt, updatedAt: String?
        let thumnailImage: String?
        
        enum CodingKeys: String, CodingKey {
            case id, url
            case shortCode = "short_code"
            case clickCount = "click_count"
            case userID = "user_id"
            case createdAt = "created_at"
            case updatedAt = "updated_at"
            case thumnailImage = "thumnailimage"
        }
    }
}

enum ShortenUrlModel{
    struct ShortenUrlRequest: Codable{
        let fullUrl: String
        enum CodingKeys: String, CodingKey{
            case fullUrl = "full_url"
        }
    }
    struct ShortenUrlResponse: Codable{
            let issuccess: Bool?
            let message, code: String?
    }
}
enum DeleteUrlModel{
    struct EmptyBody: Codable{
        
    }
    struct DeleteUrlResponse: Codable{
        let is_success: Bool?
        let message: String?
    }
}
