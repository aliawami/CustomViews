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
            Text("Order \(order.id)")
                .font(.title)
                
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
           

            
            
        }
        .frame(maxWidth:.infinity)
    }
}

#Preview {
    OrderAdmitionView(order: .constant(Orders.sampleData.first!))
}
