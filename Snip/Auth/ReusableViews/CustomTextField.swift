//
//  CustomTextField.swift
//  Snip
//
//  Created by Sai Balaji on 21/02/26.
//

import SwiftUI

struct CustomTextField: View {
    let placeHolderText: String
    @Binding var textContent: String
    var isSecureField: Bool = true
    @State private var secureBtnPressed: Bool = true
    @FocusState var isFocuessed: Bool
    
    var body: some View {
        if isSecureField{
            HStack{
                ZStack{
                    
                    SecureField(placeHolderText, text: $textContent)
                        .background(.white)
                        .opacity(self.secureBtnPressed ? 1 : 0)
                    TextField(placeHolderText, text: $textContent)
                        .background(.white)
                        .opacity(self.secureBtnPressed ? 0 : 1)
                    
                }.focused($isFocuessed)
                
                Button {
                    self.secureBtnPressed.toggle()
                    isFocuessed = true
                } label: {
                    Image(systemName: secureBtnPressed ? "eye.fill" : "eye.slash.fill")
                        .tint(.gray)
                }.disabled(self.textContent.isEmpty)
                
            }.padding()
                .clipShape(RoundedRectangle(cornerRadius: 2.0))
                .overlay(RoundedRectangle(cornerRadius: 2.0).stroke(Color.gray))
            
        }
        else{
            TextField(placeHolderText, text: $textContent)
                .focused($isFocuessed)
                .padding()
                .clipShape(RoundedRectangle(cornerRadius: 2.0))
                .overlay(RoundedRectangle(cornerRadius: 2.0).stroke(Color.gray))
        }
        
    }
}

#Preview {
    CustomTextField(placeHolderText: "Email Address", textContent: .constant(""))
}
