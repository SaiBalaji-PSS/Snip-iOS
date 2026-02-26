//
//  AddUrlView.swift
//  Snip
//
//  Created by Sai Balaji on 24/02/26.
//

import SwiftUI

struct AddUrlView: View {
    @Environment(Coordinator.self) var coordinator
    @State var thumnailImage: UIImage?
    @State var fullUrl: String = ""
    @State var viewModel = AddUrlViewModel()
    
    var body: some View {
            
        

                Form{
                    Section("Name"){
                        TextField("", text: self.$viewModel.name)
                    }
                    Section("Full Url"){
                        TextField("", text: self.$viewModel.fullUrl)
                    }
                    
                }.toolbar {
                    ToolbarItem(placement: .topBarTrailing) {
                        Button {
                            Task{
                                await self.viewModel.shortenUrl()
                            }
                        } label: {
                            Text("Save")
                        }

                    }
                }
                .alert("Info", isPresented: $viewModel.showAlert) {
                    Button("OK"){
                        if self.viewModel.addUrlResponse?.issuccess ?? false{
                            self.coordinator.popToRoot()
                        }
                    }
                } message: {
                    Text(viewModel.message)
                }

            
        
    }
}

#Preview {
    AddUrlView()
        .environment(Coordinator())
}
