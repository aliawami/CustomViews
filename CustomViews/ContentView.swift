//
//  ContentView.swift
//  CustomViews
//
//  Created by HAG on 25/03/1447 AH.
//

import SwiftUI

struct ContentView: View {
   
    var body: some View {
        
        ScrollView {
            VStack{
                CardView()
                CardView()
                CardView()
                CardView()
                CardView()
                
            }
        }
        
    }
}

#Preview {
    ContentView()
}
