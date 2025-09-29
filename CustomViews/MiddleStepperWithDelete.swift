//
//  MiddleStepperWithDelete.swift
//  CustomViews
//
//  Created by HAG on 07/04/1447 AH.
//

import SwiftUI

struct MiddleStepperWithDelete: View {
    @Bindable var cart: CartItems
    @State var cout:Int = 1
    var  deleteAction: () -> Void = {}
    init(cart: CartItems, deleteAction: @escaping () -> Void) {
        self.cart = cart
        self.cout = cart.quantity
        self.deleteAction = deleteAction
    }
        
        var body: some View {
            HStack{
                Button(action: {
                    if cart.quantity == 0{
                        deleteAction()
                    }else{
                        cart.quantity -= 1
                        cout -= 1
                    }
                    
                    
                }, label: {
                    if cart.quantity == 0{
                        Image(systemName: "trash")
                            .foregroundStyle(.red)
                            
                    } else {
                        Image(systemName: "minus.circle")
                    }
                    
                })
                
                Text("\(cart.quantity)")
                    .frame(minWidth: 20)
                    .padding(.horizontal, 10)
                Text("\(cout)")
                    .frame(minWidth: 20)
                    .padding(.horizontal, 10)
                Button {
                    cart.quantity += 1
                    cout += 1
                    
                } label: {
                    Image(systemName: "plus.circle")
                }
                
            }
        }
}

#Preview {
    MiddleStepperWithDelete(cart: CartItems.sampleData.first!
                            , deleteAction: {}
    )
}
