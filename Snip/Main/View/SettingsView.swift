//
//  SettingsView.swift
//  Snip
//
//  Created by Sai Balaji on 22/02/26.
//

import SwiftUI

struct SettingsView: View {
    @Environment(AppState.self) var appState
    
    var body: some View {
        Form{
            Button("Log Out"){
                appState.isAuthenticated = false
                UserDefaults.standard.set(nil, forKey: "TOKEN")
                UserDefaults.standard.set(nil,forKey: "EXP")
                UserDefaults.standard.set(nil, forKey: "REFRESHTOKEN")
            }
        }
    }
}

#Preview {
    SettingsView()
        .environment(AppState())
}
