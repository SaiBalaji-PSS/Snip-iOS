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
            }
        }
    }
}

#Preview {
    SettingsView()
        .environment(AppState())
}
