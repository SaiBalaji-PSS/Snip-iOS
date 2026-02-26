//
//  HomeViewModel.swift
//  Snip
//
//  Created by Sai Balaji on 23/02/26.
//

import Foundation



@Observable
class HomeViewModel{
    @ObservationIgnored
    var allUrls: AllUrlModel.AllUrlResponse?
    var deleteUrlResposne: DeleteUrlModel.DeleteUrlResponse?
    var urlList = [AllUrlModel.URLElement]()
    var showAlert: Bool = false
    var isLoading = false
    var message: String = ""
    

       
    let urlService: UrlServiceProtocol
    
    init(urlService: UrlServiceProtocol){
        self.urlService = urlService
    }
    
    
    func getAllUrls()async {
        defer{
            self.isLoading = false
        }
        self.isLoading = true
        
        do{
            self.allUrls = try await self.urlService.fetchAllUrls()
            if self.allUrls?.issucess ?? false{
                if let urlList = self.allUrls?.urls{
                    self.urlList = urlList
                }
            }
            else{
                self.showAlert = true
                self.message = self.allUrls?.message ?? ""
            }
            
        }
        catch{
            print(error)
       
            if let networkServiceError = error as? NetworkServiceErrors{
                switch networkServiceError {
                case .decodingError(let message):
                    self.message = networkServiceError.errorDescription ?? ""
                    self.showAlert = true
                    break
                case .invalidResponse(let statusCode):
                    self.message = networkServiceError.errorDescription ?? ""
                    self.showAlert = true
                    break
                case .invalidToken:
                    self.message = networkServiceError.errorDescription ?? ""
                    self.showAlert = true
                    break
                
                }
            }
            else{
                self.showAlert = true
                self.message = error.localizedDescription
            }
            
        }
       
    }
    
    func deleteUrl(id: String)async {
        defer{
            self.isLoading = false
        }
        self.isLoading = true
        do{
            self.deleteUrlResposne = try await NetworkManager().fetch(endPoint: .deleteUrl(id: id), method: .DELETE, body: nil as DeleteUrlModel.EmptyBody?)
            self.showAlert = true
            self.message = self.deleteUrlResposne?.message ?? ""
        }
        catch{
            if let networkServiceError = error as? NetworkServiceErrors{
                switch networkServiceError {
                case .decodingError(let message):
                    self.message = networkServiceError.errorDescription ?? ""
                    self.showAlert = true
                    break
                case .invalidResponse(let statusCode):
                    self.message = networkServiceError.errorDescription ?? ""
                    self.showAlert = true
                    break
                case .invalidToken:
                    self.message = networkServiceError.errorDescription ?? ""
                    self.showAlert = true
                    break
                
                }
            }
            else{
                self.showAlert = true
                self.message = error.localizedDescription
            }
        }
    }
}
