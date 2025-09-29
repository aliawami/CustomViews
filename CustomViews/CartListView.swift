//
//  CartListView.swift
//  CustomViews
//
//  Created by HAG on 07/04/1447 AH.
//

import SwiftUI

struct CartListView: View {
    @State private var cartItems:  CartService  = CartService()
    
//    init(){
//        cartItems  = CartService()
//    }
  
    var body: some View {
        VStack{
            ForEach(cartItems.cartItems){ cartItem in
                
//                CartItemCell(cartItem: cart)  {cartItems.delete(cartItem: cart)}
                HStack{
                    Text(cartItem.product.title)
                    Spacer()
                    MiddleStepperWithDelete(cart: cartItem){cartItems.delete(cartItem: cartItem)}
//                    {}
                        
                    
                }
            }
        }
        .safeAreaPadding()
       
    }
}

#Preview {
    CartListView()
}
