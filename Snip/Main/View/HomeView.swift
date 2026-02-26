//
//  HomeView.swift
//  Snip
//
//  Created by Sai Balaji on 23/02/26.
//

import SwiftUI

struct HomeView: View {
    @State var viewModel = HomeViewModel(urlService: UrlService())
    @State var coordinator = Coordinator()
    
    var body: some View {
        NavigationStack(path: $coordinator.navigationPath) {
            ZStack{
                ProgressView()
                    .opacity(self.viewModel.isLoading ? 1 : 0)
                VStack{
                    List(self.viewModel.urlList,id:\.uId){ data in
                       UrlCell(urlData: data)
                            .swipeActions {
                                Button("Delete"){
                                    Task{
                                        if let id = data.id{
                                            await self.viewModel.deleteUrl(id: "\(id)")
                                            await self.viewModel.getAllUrls()
                                        }
                                    }
                                }
                            }
                    }
                    .refreshable {
                        Task{
                            await self.viewModel.getAllUrls()
                        }
                    }
                }
                
            }
            .navigationDestination(for: Screens.self, destination: { screen in
                self.coordinator.build(screen: screen)
                    .environment(coordinator)
            })
            .onAppear(perform: {
                Task{
                    await self.viewModel.getAllUrls()
                }
            })
            .alert("Info", isPresented: self.$viewModel.showAlert, actions: {
                Button("OK"){
                    
                }
            }, message: {
                Text(self.viewModel.message)
            })
            .navigationTitle("Url List")
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        self.coordinator.push(screen: .addUrl)
                    } label: {
                        Image(systemName: "link.badge.plus")
                            .tint(.aka)
                    }

                }
            }
        }
        
        
    }
}

#Preview {
    HomeView()
}
