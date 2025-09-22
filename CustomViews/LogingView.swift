//
//  LogingView.swift
//  CustomViews
//
//  Created by HAG on 30/03/1447 AH.
//

import SwiftUI

struct LogingView: View {
    @State private var username:String = ""
    @State private var password:String = ""
    var body: some View {
        VStack{
            
            
            VStack {
                Text("Welcome")
                    .font(.largeTitle)
                Text("To our page.")
            }
            .padding(.bottom, 20)
           
            
            
            
            VStack{
                TextField(text: $username) {
                    Text("Username")
                }
                .textFieldStyle(.roundedBorder)
                .overlay{
                    RoundedRectangle(cornerRadius: 8)
                        .stroke(lineWidth: 0.6)
                    
                }
              
                SecureField(text: $password){
                    Text("Password")
                }
                .textFieldStyle(.roundedBorder)
                .overlay{
                    RoundedRectangle(cornerRadius: 8)
                        .stroke(lineWidth: 0.6)
                }
            }
            .padding(20)
            
            VStack {
                HStack{
                    Button(action: {}, label: {
                        Text("Clear")
                            .frame(maxWidth:.infinity)
                    })
                    .frame(maxWidth:.infinity)
                    
                    Button(action:{}){
                        Text("Login")
                            .frame(maxWidth:.infinity)
                    }
                    .buttonStyle(.borderedProminent)
                    
                }
                .padding(.bottom, 20)
                
                HStack {
                    Spacer()
                    Button(action:{}){
                        Text("Password reset?")
                            .font(.caption2)
                    }
                }
            }
            .padding(.horizontal, 20)
            
//            Button(action:{}){
//                Image(systemName: "faceid")
//                
//            }
            
            Button(action:{}){
                Text("Signup")
                    .underline()
            }
            .buttonStyle(.plain)
            .padding(.top, 50)
        }
        
        
    }
}

#Preview {
    LogingView()
}
