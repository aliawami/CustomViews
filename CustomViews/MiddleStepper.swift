//
//  MiddleStepper.swift
//  CustomViews
//
//  Created by HAG on 25/03/1447 AH.
//

import SwiftUI

struct MiddleStepper: View {
    @Binding  var count: Int
    var body: some View {
        HStack{
            Button {
                guard count > 0 else{
                    return
                }
                count -= 1
            } label: {
                Image(systemName: "minus.circle")
            }
            Text("\(count)")
            Button {
                count += 1
            } label: {
                Image(systemName: "plus.circle")
            }
            
        }
    }
}

#Preview {
    MiddleStepper(count: .constant(0))
}
