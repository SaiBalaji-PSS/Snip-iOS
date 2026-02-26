//
//  UrlService.swift
//  Snip
//
//  Created by Sai Balaji on 23/02/26.
//

import Foundation

protocol UrlServiceProtocol{
    func fetchAllUrls()async throws -> AllUrlModel.AllUrlResponse?
}

class UrlService: UrlServiceProtocol{
    let networkManager = NetworkManager()
    
    func fetchAllUrls() async throws -> AllUrlModel.AllUrlResponse? {
        let allUrlResponse:AllUrlModel.AllUrlResponse = try await networkManager.fetch(endPoint: .allUrls, method: .GET, body: nil as AllUrlModel.EmptyBody?)
        return allUrlResponse
    }
}
//MOCK SERVICE HERE
