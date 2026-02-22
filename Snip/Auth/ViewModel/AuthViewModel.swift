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
            print(error)
            self.message = error.localizedDescription
            self.isShowAlert = true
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
