//
//  CardView.swift
//  CustomViews
//
//  Created by HAG on 25/03/1447 AH.
//

import SwiftUI

struct CardView: View {
    @State private var count: Int = 1
    @State private var expand:Bool = false
    @State private var added:Bool = false
    var body: some View {
       
            HStack {
                VStack {
                    Image(systemName: "globe")
                        .imageScale(.large)
                        .foregroundStyle(.tint)
                    Text("Hello, world!")
                }
                .padding()
                Spacer()
                HStack {
                    Spacer()
                    
                        ZStack {
                            if(expand  && added){
                            RoundedRectangle(cornerRadius: 12)
                                    .containerRelativeFrame(
                                            .horizontal, alignment: .topLeading
                                        ) { length, axis in
                                            if axis == .vertical {
                                                return length / 3.0
                                            } else {
                                                return length * 0.05
                                            }
                                        }
//                                .frame(maxWidth: reader.size.width * 0.06,
//                                       maxHeight: reader.size.height * 0.09)
                                .foregroundStyle(Color.red)
                            }
                            if(added){
                                Button(action: {}, label: {
                                    Image(systemName: "trash")
                                        .font(.subheadline)
                                })
                                .foregroundStyle(expand ?  Color.white : Color.red)
                                
                            }
                        }
                    
                    HStack{
                        if(expand){
                          MiddleStepper(count: $count)
                            Spacer()
                        }else{
                            if(added){
                                Text("\(count)")
                            }
                        }
                        Button(action: {
                            withAnimation {
                                if(!expand){
                                    if( !added){
                                        added = true
                                    }
                                    
                                }
                                if(expand && count == 0){
                                    added = false
                                    count = 1
                                }
                                expand.toggle()
                            }
                           
                            
                        }, label: {
                            Image(systemName: "return")
                        })
                    }
                   

                        
                }
                .containerRelativeFrame(
                        .horizontal, alignment: .topLeading
                    ) { length, axis in
                        if axis == .vertical {
                            return length
                        } else {
                            return length / 3.0
                        }
                    }
//                .frame(width: expand ? reader.size.width / 3 : nil)
            }
            .padding(.horizontal)
            .overlay{
                RoundedRectangle(cornerRadius: 18)
                    .stroke(lineWidth: 1.0)
        }
        
    }
}

#Preview {
    CardView()
}
