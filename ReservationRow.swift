//
//  ReservationRow.swift
//  CustomViews
//
//  Created by HAG on 30/03/1447 AH.
//

import SwiftUI

struct ReservationRow: View {
    let reservation: Reservations
    var body: some View {
        VStack {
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
            
                RoundedRectangle(cornerRadius: 8)
                .frame(height: 0.5)
        }

        
    }
}

#Preview {
    ReservationRow(reservation: Reservations.sampleData.first!)
}
