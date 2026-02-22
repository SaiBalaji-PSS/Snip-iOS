//
//  SnipApp.swift
//  Snip
//
//  Created by Sai Balaji on 21/02/26.
//

import SwiftUI

@main
struct SnipApp: App {
    @State var appState = AppState()
    var body: some Scene {
        WindowGroup {
            if !appState.isAuthenticated{
                AuthRootView()
                    .environment(appState)
            }
            else{
                MainTabBarView()
                    .environment(appState)
            }
            
        }
    }
}
