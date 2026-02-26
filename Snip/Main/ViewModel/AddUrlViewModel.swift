//
//  AddUrlViewModel.swift
//  Snip
//
//  Created by Sai Balaji on 24/02/26.
//

import Foundation

@Observable
class AddUrlViewModel{
    var name: String = ""
    var fullUrl: String = ""
    var addUrlResponse: ShortenUrlModel.ShortenUrlResponse?
    var deleteUrlResponse: DeleteUrlModel.DeleteUrlResponse?
    var message = ""
    var isLoading = false
    var showAlert: Bool = false
    
    func shortenUrl()async {
        
        guard self.validateInput() else{return }
        defer{
            isLoading = false
        }
        
        isLoading = true
        
        do{
            self.addUrlResponse = try await NetworkManager().fetch(endPoint: .shortenUrl, method: .POST, body: ShortenUrlModel.ShortenUrlRequest(fullUrl: self.fullUrl))
            if addUrlResponse?.issuccess ?? false{
                message = "New Url Added Successfully"
                self.showAlert = true
            }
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
    
    func deleteUrl(id: String) async{
        defer{
            isLoading = false
        }
        isLoading = true
        do{
            deleteUrlResponse =  try await NetworkManager().fetch(endPoint: .deleteUrl(id: id), method: .DELETE, body: nil as DeleteUrlModel.EmptyBody?)
            if deleteUrlResponse?.is_success ?? false{
                message = "Url Deleted successfully"
                self.showAlert = true
            }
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
    
    private func validateInput() -> Bool{
        guard fullUrl.isEmpty == false else{
            self.message = "Url cannot be empty"
            self.showAlert = true
            return false
        }
        return true
    }
    
}
