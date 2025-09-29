//
//  Products.swift
//  CustomViews
//
//  Created by HAG on 03/04/1447 AH.
//

import SwiftUI


@Observable class Products{
    var id: Int
    var title: String
    
    var description: String?
    var price: Double
    
    init(id: Int, title: String, description: String? = nil, price: Double) {
        self.id = id
        self.title = title
        self.description = description
        self.price = price
    }
    
}

extension Products: Identifiable{
    
}

extension Products: Equatable{
    static func == (lhs: Products, rhs: Products) -> Bool{
        if(lhs.id == rhs.id && lhs.price == rhs.price){
            return true
        }
        return false
        
    }
}



//extension Products: Decodable{
//    private enum ProductsCodingKeys: String, CodingKey{
//        case id
//        case title
//        case price = "unit_price"
//        case description
//
//    }
//    
//
//    
//    init(from decoder: Decoder) throws {
//        let productContainer = try decoder.container(keyedBy: ProductsCodingKeys.self)
//        
//        let rawID = try? productContainer.decode(Int.self, forKey: .id)
//        let rawTitle = try? productContainer.decode(String.self, forKey: .title)
//        let rawPrice = try? productContainer.decode(Double.self, forKey: .price)
//        
//        
//        var rawDescription = try? productContainer.decodeIfPresent(String.self, forKey: .description)
//        if(rawDescription == nil){
//            rawDescription = ""
//        }
//        
//        guard let id = rawID,
//              let title = rawTitle,
//              let price = rawPrice,
//              let description = rawDescription// Double(rawPrice ?? "0.0")
//        else{
//            throw AppErrors.missingData
//        }
//        
//        self.id = id
//        self.title = title
//        self.price = price
//        self.description = description
//        
//    }
//    
//}


extension Products{
    static let sampleData = [
        Products(id: 1, title: "Product 1", description: "Product 1", price: 100.0),
        Products(id: 2, title: "Product 2", description: "Product 2", price: 200.0),
        Products(id: 3, title: "Product 3", description: "Product 3", price: 300.0),
        Products(id: 4, title: "Product 4", description: "Product 4", price: 400.0),
       ]
}

