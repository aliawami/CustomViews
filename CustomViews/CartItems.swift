//
//  CartItems.swift
//  CustomViews
//
//  Created by HAG on 03/04/1447 AH.
//

import SwiftUI


@Observable final class CartItems: Identifiable{
    let id = UUID()
    var quantity: Int
    var product: Products
    var total: Double{
        Double(quantity) * (product.price)
    }
    
    
    init(product: Products, quantity: Int) {
            self.quantity = quantity
            self.product = product
        }
}

extension CartItems{
    static var sampleData:[CartItems]{
        Products.sampleData.map({ CartItems( product: $0, quantity: 1)})
    }
    
}
