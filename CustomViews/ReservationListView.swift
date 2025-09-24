//
//  ReservationsView.swift
//  CustomViews
//
//  Created by HAG on 30/03/1447 AH.
//

import SwiftUI

struct ReservationsView: View {
    @Binding var reservations: [Reservations]
    @State private var descend: Bool = true
    var groupedBy:[ReservationType: [Reservations]]{
        return ReservationType.allCases.reduce(into: [:]) { partialResult, type in
            let items = Reservations.sampleData.filter { reservation in
                reservation.type == type
            }
            partialResult[type, default: []].append(contentsOf: items)
        }
    }
    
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
            List {
                ForEach(ReservationType.allCases, id: \.self) { type in
                    if let groupedReservations = groupedBy[type] {
                        Section(header: Text(type.rawValue)) { // Optional: Add a header with the enum's raw value
                            ForEach(groupedReservations) { reservation in
                                // Pass the reservation directly, no .wrappedValue is needed
                                ReservationRow(reservation: reservation)
                                    .padding(.vertical, 2)
                            }
                        }
                    }
                }
            }
//            List( $reservations, id:\.id, editActions: .move){ reserve in
//                ReservationRow(reservation: reserve.wrappedValue)
//                    .padding(.vertical, 2)
//            }
//            .listStyle(.plain)
//            .toolbar{
//                EditButton()
//            }
            
            
            
            /*
             ScrollView {
                 VStack{
                     Section(header:HStack{
                         Text("id")
                         Text("Appointment")
                             .frame(maxWidth: .infinity)
                         Text("Type")
                             .padding(.horizontal)
                         
                     }) {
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
             */
            
            
            
        }
        
    }
    
    
}

#Preview {
    NavigationStack{
        ReservationsView(reservations: .constant(Reservations.sampleData))
    }
    
}


extension Date{
    var myFormat:String{
        let dateFormat = DateFormatter()
        dateFormat.dateFormat = "dd/mm/yy : HH:mm a"

        return dateFormat.string(from: self)
        
    }
}
