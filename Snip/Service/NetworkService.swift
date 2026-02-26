//
//  NetworkService.swift
//  Snip
//
//  Created by Sai Balaji on 21/02/26.
//

import Foundation

struct Constant{
    static let BASE_URL = "http://127.0.0.1:3000/"
}
enum HttpMethods: String{
    case GET = "GET"
    case POST = "POST"
    case DELETE = "DELETE"
}
enum APIEndPoint{
    case login
    case signup
    case allUrls
    case shortenUrl
    case deleteUrl(id: String)
    case refreshAccessToken
    
    var url: URL{
        switch self {
        case .login:
            return URL(string: Constant.BASE_URL + "api/auth/login")!
        case .signup:
            return URL(string: Constant.BASE_URL + "api/auth/signup")!
        case .allUrls:
            return URL(string: Constant.BASE_URL + "api/snip/allurls")!
        case .shortenUrl:
            return URL(string: Constant.BASE_URL + "api/snip/shortenurl")!
        case .deleteUrl(let id):
            return URL(string: Constant.BASE_URL + "api/snip/deleteurl/\(id)")!
        case .refreshAccessToken:
            return URL(string: Constant.BASE_URL + "api/auth/refresh")!
        }
    }
}
enum NetworkServiceErrors: Error{
    case decodingError(message: String)
    case invalidResponse(statusCode: Int)
    case invalidToken
    
    var errorDescription: String? {
          switch self {
          case .decodingError(let message):
              return "Decoding Failed: \(message)"
              
          case .invalidResponse(let statusCode):
              return "Invalid response from server. Status code: \(statusCode)"
          case .invalidToken:
              return "Invalid token. Logout and sign in again"
              
          
          }
      }
    
}

protocol NetworkServiceProtocol{
    //generic fetch for any url
    
    func performRefreshRequest<T:Decodable,U:Encodable>(endPoint: APIEndPoint,method: HttpMethods,body: U?)async throws -> T
    
    func fetch<T:Decodable,U: Codable>(url: URL,method: HttpMethods,body: U?) async throws -> T
    
    func fetch<T:Decodable,U: Codable>(endPoint: APIEndPoint,method: HttpMethods,body: U?) async throws -> T
}

//Default implemntation for endpoint fetch. We need to implement only func fetch<T:Codable>(url: URL) async throws -> T
//DRY (Don’t Repeat Yourself): We only have to implement the raw URL logic once in the concrete class.
//Separation of Concerns: The protocol extension handles the transformation from an abstraction (APIEndPoint) to a concrete requirement (URL), keeping our main NetworkManager implementation clean and focused purely on the network request.

extension NetworkServiceProtocol{
    func fetch<T:Decodable,U: Codable>(endPoint: APIEndPoint,method: HttpMethods,body: U?) async throws -> T{
        return try await self.fetch(url: endPoint.url, method: method, body: body)
        
    }
}


final class NetworkManager: NetworkServiceProtocol{
    
    
    private let session: URLSession
    private let decoder = JSONDecoder()
    
    init(session: URLSession = .shared) {
        self.session = session
    }
    
    func fetch<T: Decodable, U: Encodable>(
        url: URL,
        method: HttpMethods,
        body: U?
    ) async throws -> T{
        
        var request = URLRequest(url: url)
        request.httpMethod = method.rawValue
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        
        //If body is present add it in post
        if let body{
            request.httpBody = try JSONEncoder().encode(body)
        }
        
       
        
        if let token = UserDefaults.standard.string(forKey: "TOKEN") {
            if let refreshToken = UserDefaults.standard.string(forKey: "REFRESHTOKEN"){
                
                
                let exp = UserDefaults.standard.integer(forKey: "EXP")
                let expiryDate = Date(timeIntervalSince1970: TimeInterval(exp))
                
                if Date() < expiryDate{
                    print("Token NOT expired")
                    // use existing token
                    request.setValue("Bearer \(token)", forHTTPHeaderField: "Authorization")
                }
                else{
                    //token expired user refresh token to get updated access token
                    let refExp = UserDefaults.standard.integer(forKey: "REFEXP")
                    let expiryDate = Date(timeIntervalSince1970: TimeInterval(refExp))
                    if Date() < expiryDate{
                        //refresh token expired then force logout user
                        throw NetworkServiceErrors.invalidToken
                    }
                    let refreshTokenResponse: RefreshTokenModel.RefreshTokenResponse = try await self.performRefreshRequest(endPoint: .refreshAccessToken, method: .POST, body: RefreshTokenModel.RefreshTokenRequest(refreshToken: refreshToken))
                    if let newAccessToken = refreshTokenResponse.accessToken{
                        UserDefaults.standard.set(newAccessToken, forKey: "TOKEN")
                        request.setValue("Bearer \(newAccessToken)", forHTTPHeaderField: "Authorization")
                    }
                }
            }
            else{
                
                throw NetworkServiceErrors.invalidToken
            }
            
        }
        
        let(data,response) = try await session.data(for: request)
        
        guard let httpResposne = response as? HTTPURLResponse else{
            throw NetworkServiceErrors.invalidResponse(statusCode: -1)
        }
        guard (200...299).contains(httpResposne.statusCode) else{throw NetworkServiceErrors.invalidResponse(statusCode: httpResposne.statusCode)}
        
        return try JSONDecoder().decode(T.self, from: data)
        
    }
    
    
    func performRefreshRequest<T, U>(endPoint: APIEndPoint, method: HttpMethods, body: U?) async throws -> T where T : Decodable, U : Encodable {
        var request = URLRequest(url: endPoint.url)
        request.httpMethod = method.rawValue
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        
        //If body is present add it in post
        if let body{
            request.httpBody = try JSONEncoder().encode(body)
        }
        
       
        let(data,response) = try await session.data(for: request)
        
        
        guard let httpResposne = response as? HTTPURLResponse else{
            throw NetworkServiceErrors.invalidResponse(statusCode: -1)
        }
        guard (200...299).contains(httpResposne.statusCode) else{throw NetworkServiceErrors.invalidResponse(statusCode: httpResposne.statusCode)}
        
        return try JSONDecoder().decode(T.self, from: data)
    }
}





