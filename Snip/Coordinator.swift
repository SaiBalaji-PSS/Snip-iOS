//
//  Coordinator.swift
//  Snip
//
//  Created by Sai Balaji on 21/02/26.
//

import Foundation
import SwiftUI


enum Screens{
    case login
    case signUp
    
}

@Observable
class Coordinator{
    
    var navigationPath = NavigationPath()
    
    @ViewBuilder
    func build(screen: Screens)  -> some View{
        switch screen {
        case .login:
             LoginView()
        case .signUp:
             SignupView()
        }
    }
    
    func push(screen: Screens){
        self.navigationPath.append(screen)
    }
    func pop(){
        self.navigationPath.removeLast()
    }
    func popToRoot(){
        self.navigationPath.removeLast(self.navigationPath.count)
    }
    
    
    
}
