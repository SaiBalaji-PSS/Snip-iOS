//
//  AuthViewModel.swift
//  Snip
//
//  Created by Sai Balaji on 22/02/26.
//

import Foundation





@Observable
class AuthViewModel{
    
    
    var email: String = ""
    var password: String = ""
    var userName: String = ""
    
    var loginResponse: AuthModel.LoginResponse?
    var signUpResposne: AuthModel.SignupResponse?
    var isLoading: Bool = false
    var isShowAlert: Bool = false
    
    var message: String?
    
    
    @ObservationIgnored
    let service: AuthProtocol
    
    init(service: AuthProtocol) {
        self.service = service
    }
    
    func login()async {
        
        guard self.performValidation()else {return }
        self.isLoading = true
        defer{
            self.isLoading = false //called when the function scope is exited
        }
        do{
            self.loginResponse = try await service.login(email: self.email, password: self.password)
            self.message = self.loginResponse?.message ?? ""
            if self.loginResponse?.issuccess == false{
                //show error alert only when login fails
                self.isShowAlert = true
            }
            else{
                if let token = loginResponse?.token{
                    UserDefaults.standard.set(token
                                              , forKey: "TOKEN")
                }
                if let refreshToken = loginResponse?.refresh_token{
                    UserDefaults.standard.set(refreshToken, forKey: "REFRESHTOKEN")
                }
                if let exp = loginResponse?.exp{
                    UserDefaults.standard.set(exp, forKey: "EXP")
                }
                if let refExp = loginResponse?.ref_exp{
                    UserDefaults.standard.set(refExp, forKey: "REFEXP")
                }
            }
            
            
            
        }
        catch{
            print(error)
            self.message = error.localizedDescription
            self.isShowAlert = true
        }
        
        
    }
    
    func signUp()async {
        guard self.performValidation()else {return }
        self.isLoading = true
        defer{
            self.isLoading = false
        }
        do{
            self.signUpResposne = try await  service.signUp(email: self.email, password: self.password,userName: userName)
            self.message = self.signUpResposne?.message ?? ""
            //show alert irrespective of login success or failure
            self.isShowAlert = true
        }
        catch{
            if let networkServiceError = error as? NetworkServiceErrors{
                switch networkServiceError {
                case .decodingError(let message):
                    self.message = networkServiceError.errorDescription ?? ""
                    self.isShowAlert = true
                    break
                case .invalidResponse(let statusCode):
                    self.message = networkServiceError.errorDescription ?? ""
                    self.isShowAlert = true
                    break
                case .invalidToken:
                    self.message = networkServiceError.errorDescription ?? ""
                    self.isShowAlert = true
                    break
                
                }
            }
            else{
                self.isShowAlert = true
                self.message = error.localizedDescription
            }
        }
        
        
    }
    
    
    private func performValidation() -> Bool{
        guard Validator.isValidEmail(self.email.lowercased().replacingOccurrences(of: " ", with: "").trimmingCharacters(in: .whitespaces)) else{
            self.message = "Invalid email id"
            self.isShowAlert = true
            return false
        }
        
        return true
    }
    
}

struct Validator {
    
    static func isValidEmail(_ email: String) -> Bool {
        let emailRegex =
        #"^[A-Z0-9a-z._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$"#
        
        let predicate = NSPredicate(format: "SELF MATCHES %@", emailRegex)
        return predicate.evaluate(with: email)
    }
}

