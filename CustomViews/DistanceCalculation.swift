//
//  DistanceCalculation.swift
//  CustomViews
//
//  Created by HAG on 26/03/1447 AH.
//

import Foundation
import CoreLocation
import MapKit




struct DistanceCalculation{
    
    
    
    //26.580955531801834, 49.973599672168234
    let startCoordinate = CLLocationCoordinate2D(latitude: 26.580955531801834, longitude: 49.973599672168234) // Example: New York City
    
//    26.574546005819155, /*49.970209360168965*/
    let endCoordinate = CLLocationCoordinate2D(latitude: 26.574546005819155, longitude: 49.970209360168965) // Example: Los Angeles
    
    
    func calculate() {
        let startPlacemark = MKPlacemark(coordinate: startCoordinate)
        let endPlacemark = MKPlacemark(coordinate: endCoordinate)

        let startMapItem = MKMapItem(placemark: startPlacemark)
        let endMapItem = MKMapItem(placemark: endPlacemark)
        
        let request = MKDirections.Request()
        request.source = startMapItem
        request.destination = endMapItem
        request.transportType = .automobile // Or .walking, .transit, .any

        
        
        
        
        let directions = MKDirections(request: request)
        directions.calculate { response, error in
            guard let response = response, error == nil else {
                print("Error calculating directions: \(error?.localizedDescription ?? "Unknown error")")
                return
            }

            if let route = response.routes.first {
                // The distance is available in meters
                let distanceInMeters = route.distance
                let distanceInKilometers = distanceInMeters / 1000.0
                print("Route distance: \(distanceInKilometers) km")
               

                // You can also access other route information like expected travel time
                let expectedTravelTime = route.expectedTravelTime
                print("Expected travel time: \(expectedTravelTime / 60) minutes")
//                return distanceInKilometers
            }
        }
        
    }

    
    

   


}
