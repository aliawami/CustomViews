//
//  CartItemCell.swift
//  CustomViews
//
//  Created by HAG on 07/04/1447 AH.
//

import SwiftUI

struct CartItemCell: View {
    @Bindable var cartItem: CartItems
    let deleteAction: () -> Void
   
    var body: some View {
        HStack{
            Text(cartItem.product.title)
//            MiddleStepperWithDelete(cart.quantity: $cartItem.quantity) {deleteAction()}
                
            
        }
    }
}

#Preview {
    CartItemCell(cartItem: CartItems.sampleData.first!, deleteAction: {})
}
