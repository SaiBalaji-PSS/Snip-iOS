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
    
    var url: URL{
        switch self {
        case .login:
            return URL(string: Constant.BASE_URL + "api/auth/login")!
        case .signup:
            return URL(string: Constant.BASE_URL + "api/auth/signup")!
        }
    }
}
enum NetworkServiceErrors: Error{
    case decodingError(message: String)
    case invalidResponse(statusCode: Int)
    
}

protocol NetworkServiceProtocol{
    //generic fetch for any url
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
        if let token = UserDefaults.standard.string(forKey: "TOKEN"){
            request.setValue(token, forHTTPHeaderField: "Authorization")
        }
        let(data,response) = try await session.data(for: request)
        
        guard let httpResposne = response as? HTTPURLResponse else{
            throw NetworkServiceErrors.invalidResponse(statusCode: -1)
        }
        guard (200...299).contains(httpResposne.statusCode) else{throw NetworkServiceErrors.invalidResponse(statusCode: httpResposne.statusCode)}
        
        return try JSONDecoder().decode(T.self, from: data)
        
    }
}





