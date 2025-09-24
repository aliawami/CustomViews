//
//  Reservations.swift
//  CustomViews
//
//  Created by HAG on 30/03/1447 AH.
//

import SwiftUI




struct Reservations: Identifiable{
    let id: Int
    var appointement: Date
    var comment:String?
    let type:ReservationType
    var status: ReservationStatus
    
    init(id: Int, appointement: Date, comment: String? = "", type: ReservationType, status: ReservationStatus = .new) {
        self.id = id
        self.appointement = appointement
        self.comment = comment
        self.type = type
        self.status = status
    }
    
    
}

enum ReservationStatus: String, CaseIterable{
    case new
    case reserved
    case cancelled
    case accepted
    case completed
    
}




enum ReservationType: String, CaseIterable, Equatable{
    case online = "online"
    case walkin = "walkIn"
    
    case none = " none "
    
    
    static func == (lhs: Self, rhs: Self) -> Bool{
        lhs.rawValue == rhs.rawValue
    }
    
}

//extension ReservationType: Equatable{
//    func == (lhs: Self, rhs: Self) -> Bool{
//        lhs.rawValue == rhs.rawValue
//    }
//    
//}

extension ReservationType: Decodable{
    init(from decoder: Decoder) throws {
        let container = try decoder.singleValueContainer()
        let type = try? container.decode(String.self)
        switch type{
            case "walk_in": self = .walkin
            case "online": self = .online
            default:
                self = .none
        }
    }
}

extension ReservationType{
    var color:Color{
        switch self{
        case .online:
            return .green
        case .walkin:
            return .yellow
        case .none:
            return .gray
        }
    }
}


extension Reservations{
    static var sampleData = [
        Reservations(id: 1, appointement: Date.now,  type: .walkin),
        Reservations(id: 2, appointement: Date.now,  type: .online),
        Reservations(id: 3, appointement: Date.now,  type: .online),
        Reservations(id: 4, appointement: Date.now,  type: .online),
        Reservations(id: 5, appointement: Date.now,  type: .none),
        Reservations(id: 6, appointement: Date.now,  type: .none),
        Reservations(id: 7, appointement: Date.now,  type: .walkin),
        Reservations(id: 8, appointement: Date.now,  type: .online),
        Reservations(id: 9, appointement: Date.now,  type: .walkin),
        
    ]
}


