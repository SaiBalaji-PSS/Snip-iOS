//
//  MainTabBarView.swift
//  Snip
//
//  Created by Sai Balaji on 22/02/26.
//

import SwiftUI

struct MainTabBarView: View {
    @Environment(AppState.self) var appState
    var coordinator = Coordinator()
    
    var body: some View {
        TabView {
            Tab("My Links",systemImage: "link"){
                coordinator.build(screen: .home)
            }
            Tab("Settings",systemImage: "gear"){
                coordinator.build(screen: .settings)
            }
        }.tint(.aka)
    }
}

#Preview {
    MainTabBarView()
        .environment(AppState())
}
