//
//  ContentView.swift
//  Snip
//
//  Created by Sai Balaji on 21/02/26.
//

import SwiftUI

struct AuthRootView: View {
    @Environment(AppState.self) var appState
    @State var coordinator = Coordinator()
    var body: some View {
        NavigationStack(path: $coordinator.navigationPath, root: {
            self.coordinator.build(screen: .login)
                .environment(coordinator)
                .navigationDestination(for: Screens.self) { screen in
                    coordinator.build(screen: screen)
                        .environment(coordinator)
                        
                }
                .navigationBarHidden(true)
        })
    }
}

#Preview {
    AuthRootView()
        .environment(AppState())
}
