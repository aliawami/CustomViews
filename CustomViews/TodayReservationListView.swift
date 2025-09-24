//
//  TodayReservationListView.swift
//  CustomViews
//
//  Created by HAG on 02/04/1447 AH.
//

import SwiftUI

struct TodayReservationListView: View {
    @Binding var reservations: [Reservations]
    @State private var descend: Bool = true
  
    var body: some View {
        VStack {
            HStack{
                Spacer()
                Button(action: {
                    descend.toggle()
                }){
                    Image(systemName: descend ?  "arrow.down" : "arrow.up")
                }
            }
            .padding(.horizontal)
            .padding(.bottom)
         
            List( $reservations, id:\.id, editActions: .move){ reserve in
                ReservationRow(reservation: reserve.wrappedValue)
                    .padding(.vertical, 2)
            }
            .listStyle(.plain)
            .toolbar{
                EditButton()
            }

        }
    }
}

#Preview {
    TodayReservationListView(reservations: .constant(Reservations.sampleData))
}
