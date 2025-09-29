//
//  Orders.swift
//  CustomViews
//
//  Created by HAG on 02/04/1447 AH.
//

import Foundation


struct Orders: Identifiable{
    let id:Int
    let createdAt: Date
    let userName: String
    let reservation: Reservations
    let orderStatus: OrderStatus
    var items:[CartItems]
    var total:Double{
        items.reduce(into: 0.0) { partialResult, cartItem in
            partialResult += cartItem.total
        }
    }
    
   
    
    
}



enum OrderStatus: String, CaseIterable{
    case new
    case reserved
    case cancelled
    case accepted
    case completed
    
}

extension Orders{
    static let sampleData = [
        Orders(id: 1, createdAt: Date.now, userName: "Ali", reservation: Reservations.sampleData.first!, orderStatus: .new, items: Products.sampleData.map({ product in
            CartItems(product: product,quantity: 1 )
        }))
    ]
}
