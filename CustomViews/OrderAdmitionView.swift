//
//  OrderAdmition.swift
//  CustomViews
//
//  Created by HAG on 02/04/1447 AH.
//

import SwiftUI

struct OrderAdmitionView: View {
    @Binding var order: Orders
    
    var body: some View {
        VStack(alignment: .leading) {
            
            
            List{
                Section{
                    Label{
                        Text("\(order.id)")
                    }icon: {
                        Image(systemName: "note")
                            .font(.title3)
                    }
                    Label{
                        Text(order.userName)
                    }icon: {
                        Image(systemName: "person")
                            .font(.title3)
                    }
                    
                    Label {
                        Text(order.createdAt.myFormat)
                    } icon: {
                        Image(systemName: "clock")
                            .font(.title3)
                    }
                    
                    Label{
                        Text(order.reservation.comment ?? "Comment")
                    } icon: {
                        Image(systemName: "note.text")
                            .font(.title3)
                    }
                    Label{
                        Text("\(order.total, specifier: "%.2f")")
                    } icon: {
                        Image(systemName: "car")
                            .font(.title3)
                    }
                }
                
                Section{
                    ForEach(order.items){item in
                        CartItemView(cartItem: item)
                        
                    }
                    
                } header: {
                    Text("Services")
                }
                
            }
            .listStyle(.plain)
            
            
            
            HStack {
                Button{
                    
                } label: {
                    Text("Decline")
                        .frame(maxWidth:.infinity)
                }
                .buttonStyle(.plain)
                .padding(.horizontal)
                Button{
                    
                } label: {
                    Text("Accept")
                        .frame(maxWidth:.infinity)
                }
                .buttonStyle(.borderedProminent)
                .padding(.horizontal)
            }
            
            
            
            
        }
//        .padding()
//        .frame(maxWidth:.infinity)
    }
}

#Preview {
    NavigationStack{
        
        OrderAdmitionView(order: .constant(Orders.sampleData.first!))
    }
}
