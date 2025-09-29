//
//  CartItemView.swift
//  CustomViews
//
//  Created by HAG on 03/04/1447 AH.
//

import SwiftUI

struct CartItemView: View {
    let cartItem: CartItems
   
    @State private var quantity:Int = 1
    let range = 1...50
    
    var body: some View {
        VStack {
            HStack {
                VStack(alignment:.leading){
                    Text(cartItem.product.title )
                    
                    Text("\(cartItem.product.price, specifier: "%.2f")")
                        .font(.caption)
                }
                
                    Spacer()
                    Text("\(quantity)")
//                    Spacer()
                
                //            Spacer()
                //            Text("\(cartItem.quantity)")
                //                .fontWeight(.semibold)
                //            Spacer()
//                Text("\(cartItem.total, specifier: "%.2f")")
//                    .font(.callout)
            }
            .onAppear{
                quantity = cartItem.quantity
            }
            RoundedRectangle(cornerRadius: 8)
                .frame(height:0.5)
        }
    }
}

#Preview {
    CartItemView(cartItem: Orders.sampleData.first!.items.first!)
}
