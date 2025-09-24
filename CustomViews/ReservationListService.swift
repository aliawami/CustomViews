//
//  ReservationListService.swift
//  CustomViews
//
//  Created by HAG on 02/04/1447 AH.
//

import SwiftUI



@Observable
class ReservationListService{
    let reservations : [Reservations]
    var groupedBy: [ReservationType: [Reservations]]{
        var group:[ReservationType: [Reservations]] = [:]
       
        let groupBy = Dictionary(grouping: reservations, by: {$0.type})
        for atype in groupBy.keys{
            group[atype] = groupBy[atype] ?? []
            
        }
        
        
        return group
    }
    
    init(reservations: [Reservations] = Reservations.sampleData) {
//        var groupedBy: [ReservationType: [Reservations]]{
//            Dictionary(grouping: reservations, by: {$0.type})
//        }
        
        self.reservations = reservations
    }
}



