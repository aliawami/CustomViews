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
