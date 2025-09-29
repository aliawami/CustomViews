//
//  CartService.swift
//  CustomViews
//
//  Created by HAG on 07/04/1447 AH.
//

import SwiftUI



@Observable
class CartService{
    var cartItems: [CartItems]
    
    init(cartItems: [CartItems] = CartItems.sampleData) {
        self.cartItems = cartItems
    }
    
    
    func delete(cartItem: CartItems){
        if let index = cartItems.firstIndex(where: { item in
            item.id == cartItem.id
        }){
            cartItems.remove(at: index)
        }
       
    }
}
