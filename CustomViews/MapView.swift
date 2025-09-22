//
//  MapView.swift
//  CustomViews
//
//  Created by HAG on 26/03/1447 AH.
//

import SwiftUI
import CoreLocation

struct MapView: View {
    
    let distanceCalculation = DistanceCalculation()
    

    
    
    var body: some View {
        VStack {
            Text("Hello, World!")
            Button {
                distanceCalculation.calculate()
                
            } label: {
                Text("Cal")
            }

        }
    }
}

#Preview {
    MapView()
}
