//
//  MainTabBarView.swift
//  Snip
//
//  Created by Sai Balaji on 22/02/26.
//

import SwiftUI

struct MainTabBarView: View {
    @Environment(AppState.self) var appState
    var body: some View {
        TabView {
            Tab("Home",systemImage: "house.fill"){
                Text("Home View")
            }
            Tab("Settings",systemImage: "gear"){
                SettingsView()
            }
        }
    }
}

#Preview {
    MainTabBarView()
        .environment(AppState())
}
