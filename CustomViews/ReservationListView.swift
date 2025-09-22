//
//  ReservationsView.swift
//  CustomViews
//
//  Created by HAG on 30/03/1447 AH.
//

import SwiftUI

struct ReservationsView: View {
    let reservations: [Reservations]
    
    
    var body: some View {
        VStack {
            List{
                ForEach( reservations){ reservation in
                    HStack{
                        Text(reservation.id.description)
                        Text(reservation.appointement.myFormat)
                            .frame(maxWidth: .infinity)
                        Text(reservation.type.rawValue)
                            .padding(.horizontal)
                            .overlay{
                                RoundedRectangle(cornerRadius: 8)
                                    
                                    .stroke(reservation.type.color, lineWidth: 1.0)
                            }
                    }
                }
            }
            
            
            
        }
        
    }
    
    
}

#Preview {
    ReservationsView(reservations: Reservations.sampleData)
}


extension Date{
    var myFormat:String{
        let dateFormat = DateFormatter()
        dateFormat.dateFormat = "dd/mm/yy : HH:mm a"

        return dateFormat.string(from: self)
        
    }
}
